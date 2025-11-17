const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.sample = functions.https.onCall((data, context) => {
  const a = data.a;
  const b = data.b;

  // Basic validation: check if inputs are numbers
  if (typeof a !== "number" || typeof b !== "number") {
    throw new functions.https.HttpsError(
      "invalid-argument",
      'The function must be called with two numbers "a" and "b".',
    );
  }

  // Perform addition
  const sum = a + b;

  return { result: sum };
});
