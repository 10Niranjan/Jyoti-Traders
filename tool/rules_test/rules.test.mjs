// Runs firestore.rules in the local Firestore emulator. `npm test` here.
// Covers the order money checks, the retailer stock write and what a tampered
// app must not be able to do.
import { readFileSync } from 'node:fs';
import { after, before, test } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import { deleteDoc, doc, getDoc, setDoc, updateDoc, serverTimestamp } from 'firebase/firestore';

let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-jyoti',
    firestore: {
      rules: readFileSync(process.env.RULES_FILE ?? new URL('../../firestore.rules', import.meta.url), 'utf8'),
      host: '127.0.0.1',
      port: 8080,
    },
  });
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, 'users/r1'), { role: 'customer', status: 'approved' });
    await setDoc(doc(db, 'products/p1'), { name: 'Rice', price: 100, stock: 40 });
  });
  await seedAccounts();
});

after(() => env.cleanup());

const retailer = () => env.authenticatedContext('r1').firestore();
let n = 0;

// Same arithmetic the app does (OrderModel.toFirestore), so float results match.
function order({ subtotal, discount = null, couponCode = null, delivery = 120, grandTotal }) {
  return {
    userId: 'r1',
    subtotal,
    deliveryCharge: delivery,
    couponCode,
    discount,
    grandTotal: grandTotal ?? subtotal - (discount ?? 0) + delivery,
    orderStatus: 'pending',
    paymentStatus: 'pending',
    createdAt: serverTimestamp(),
  };
}
const place = (o) => setDoc(doc(retailer(), `orders/o${++n}`), o);

test('order without a coupon is allowed', () =>
  assertSucceeds(place(order({ subtotal: 3000 }))));

test('WELCOME10 at its ₹250 cap is allowed', () =>
  assertSucceeds(place(order({ subtotal: 3000, couponCode: 'WELCOME10', discount: 250 }))));

test('WELCOME10 above the cap is refused', () =>
  assertFails(place(order({ subtotal: 3000, couponCode: 'WELCOME10', discount: 300 }))));

test('FLAT5 with the app-computed fractional discount is allowed', () => {
  const subtotal = 7777.7;
  return assertSucceeds(
    place(order({ subtotal, couponCode: 'FLAT5', discount: (subtotal * 5) / 100 })),
  );
});

test('FLAT5 below its ₹5,000 minimum is refused', () =>
  assertFails(place(order({ subtotal: 4000, couponCode: 'FLAT5', discount: 200 }))));

test('an unknown coupon code is refused', () =>
  assertFails(place(order({ subtotal: 3000, couponCode: 'FREE100', discount: 100 }))));

test('a discount with no coupon code is refused', () =>
  assertFails(place(order({ subtotal: 3000, discount: 100 }))));

test('discount equal to the whole subtotal is refused', () =>
  assertFails(place(order({ subtotal: 3000, couponCode: 'WELCOME10', discount: 3000 }))));

test('a grand total lower than subtotal - discount + delivery is refused', () =>
  assertFails(place(order({ subtotal: 3000, grandTotal: 10 }))));

test('a negative delivery charge is refused', () =>
  assertFails(place(order({ subtotal: 3000, delivery: -500 }))));

test('below the ₹2,500 minimum is still refused', () =>
  assertFails(place(order({ subtotal: 2000 }))));

test('retailer may lower stock (placing an order)', () =>
  assertSucceeds(updateDoc(doc(retailer(), 'products/p1'), { stock: 38 })));

test('retailer may not set negative stock', () =>
  assertFails(updateDoc(doc(retailer(), 'products/p1'), { stock: -1 })));

test('retailer may not set stock to text', () =>
  assertFails(updateDoc(doc(retailer(), 'products/p1'), { stock: 'lots' })));

test('retailer may not change the price', () =>
  assertFails(updateDoc(doc(retailer(), 'products/p1'), { price: 1 })));

// ---- What a tampered app must not be able to do ----

const as = (uid) => env.authenticatedContext(uid).firestore();
const seed = (path, data) =>
  env.withSecurityRulesDisabled((ctx) => setDoc(doc(ctx.firestore(), path), data));
const customer = (status) => ({ role: 'customer', status, isApproved: status === 'approved' });

async function seedAccounts() {
  await seed('users/r2', customer('approved'));
  await seed('users/new', customer('pending'));
  await seed('users/admin', { role: 'admin', status: 'approved', isApproved: true });
  const mine = { userId: 'r2', orderStatus: 'pending', paymentStatus: 'pending', createdAt: new Date() };
  await seed('orders/fresh', mine);
  await seed('orders/old', { ...mine, createdAt: new Date(Date.now() - 11 * 60 * 1000) });
  await seed('orders/confirmed', { ...mine, orderStatus: 'confirmed' });
}

test('signed-out visitors read nothing', async () => {
  const db = env.unauthenticatedContext().firestore();
  await assertFails(getDoc(doc(db, 'products/p1')));
  await assertFails(getDoc(doc(db, 'orders/fresh')));
});

test("another retailer's order and profile are private", async () => {
  await assertFails(getDoc(doc(as('r1'), 'orders/fresh')));
  await assertFails(getDoc(doc(as('r1'), 'users/r2')));
  await assertSucceeds(getDoc(doc(as('admin'), 'orders/fresh')));
});

test('a retailer cannot approve themselves or become admin', async () => {
  await assertFails(updateDoc(doc(as('new'), 'users/new'), { status: 'approved' }));
  await assertFails(updateDoc(doc(as('new'), 'users/new'), { isApproved: true }));
  await assertFails(updateDoc(doc(as('r2'), 'users/r2'), { role: 'admin' }));
  await assertFails(setDoc(doc(as('x'), 'users/x'), { role: 'admin', status: 'pending' }));
  await assertFails(setDoc(doc(as('y'), 'users/y'), customer('approved')));
});

test('an unapproved retailer cannot order or move stock', async () => {
  await assertFails(
    setDoc(doc(as('new'), 'orders/u1'), { ...order({ subtotal: 3000 }), userId: 'new' }),
  );
  await assertFails(updateDoc(doc(as('new'), 'products/p1'), { stock: 1 }));
});

test('an order cannot be placed in someone else\'s name or pre-marked paid', async () => {
  await assertFails(place({ ...order({ subtotal: 3000 }), userId: 'r2' }));
  await assertFails(place({ ...order({ subtotal: 3000 }), paymentStatus: 'paid' }));
  await assertFails(place({ ...order({ subtotal: 3000 }), orderStatus: 'delivered' }));
});

test('an owner can claim payment but not confirm it', async () => {
  await assertFails(updateDoc(doc(as('r2'), 'orders/fresh'), { paymentStatus: 'paid' }));
  await assertSucceeds(updateDoc(doc(as('r2'), 'orders/fresh'), { paymentStatus: 'payment_claimed' }));
});

test('cancelling is limited to your own pending order inside 10 minutes', async () => {
  const cancel = (uid, id) =>
    updateDoc(doc(as(uid), `orders/${id}`), { orderStatus: 'cancelled' });
  await assertFails(cancel('r1', 'fresh'));
  await assertFails(cancel('r2', 'old'));
  await assertFails(cancel('r2', 'confirmed'));
  await assertSucceeds(cancel('r2', 'fresh'));
});

test('orders cannot be deleted, even by the admin', () =>
  assertFails(deleteDoc(doc(as('admin'), 'orders/old'))));

test('retailers cannot write catalogue, settings or broadcasts', async () => {
  await assertFails(setDoc(doc(as('r2'), 'categories/c1'), { name: 'x' }));
  await assertFails(setDoc(doc(as('r2'), 'products/new'), { name: 'x', price: 1 }));
  await assertFails(deleteDoc(doc(as('r2'), 'products/p1')));
  await assertFails(setDoc(doc(as('r2'), 'config/delivery'), { ratePerKm: 0 }));
  await assertFails(setDoc(doc(as('r2'), 'broadcasts/b1'), { title: 'x' }));
});
