const admin = require("firebase-admin/app");
admin.initializeApp();

const sample = require("./sample.js");
exports.sample = sample.sample;
