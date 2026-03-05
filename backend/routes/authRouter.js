const express = require("express");
const router = express.Router();
const authController = require("../controllers/authController");

// تسجيل مستخدم جديد
router.post("/register", authController.signup);

// تسجيل الدخول
router.post("/login", authController.login);

module.exports = router;
