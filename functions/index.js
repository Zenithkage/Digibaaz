const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

/**
 * Cloud Function for GST (Goods and Services Tax) and TCS (Tax Collected at Source) logic.
 * This would trigger on new sales/transactions to calculate and record tax amounts.
 * The "_3d" suffix is kept to align with the project's thematic naming.
 */
exports.gst_tcs_logic_3d = functions.firestore
  .document('sales/{saleId}')
  .onCreate((snap, context) => {
    // 1. Get the transaction data from the snapshot.
    const saleData = snap.data();

    // 2. Calculate GST and TCS based on the product type and price.
    const gstAmount = saleData.price * 0.18; // Example: 18% GST
    const tcsAmount = saleData.price * 0.01; // Example: 1% TCS

    // 3. Update the sale document with tax info.
    return snap.ref.update({
      gstAmount,
      tcsAmount,
      processed: true,
    });
  });

/**
 * Cloud Function to manage seller wallets on a transaction.
 * This would trigger after a successful payment to credit the seller's account.
 */
exports.transaction_wallet_3d = functions.https.onCall(async (data, context) => {
  // 1. Check for authenticated user.
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'The function must be called while authenticated.');
  }

  // 2. Get transaction details from the call.
  const { transactionId, sellerId, amount } = data;

  // 3. In a real-world scenario, you would use a transaction to ensure atomicity.
  const sellerRef = admin.firestore().collection('users').doc(sellerId);
  const sellerDoc = await sellerRef.get();

  if (!sellerDoc.exists) {
    throw new functions.https.HttpsError('not-found', 'Seller not found.');
  }

  const currentBalance = sellerDoc.data().walletBalance || 0;
  const newBalance = currentBalance + amount;

  // 4. Update the seller's wallet balance.
  await sellerRef.update({ walletBalance: newBalance });

  return { status: 'success', newBalance };
});


/**
 * Cloud Function for fraud detection.
 * This could be triggered by user reports or by analyzing transaction patterns.
 */
exports.fraud_checks_3d = functions.https.onCall((data, context) => {
  // 1. Get data for the check (e.g., userId, transactionId).
  const { userId, transactionDetails } = data;

  // 2. Run fraud detection logic.
  // - Check for unusual transaction frequency.
  // - Check against known fraud patterns.
  // - etc.

  console.log(`Running fraud check on user: ${userId}`);

  // 3. Return a risk score or flag the user/transaction.
  return { riskScore: 0.1 }; // Example: Low risk
});
