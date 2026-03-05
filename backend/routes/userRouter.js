// backend/routes/userRouter.js
const express = require("express");
const router = express.Router();
const { requireAuth } = require("../middleware/authMiddleware");
const { getProfile, updateProfile } = require("../controllers/userController");

// عرض بيانات المستخدم الحالي
router.get("/me", requireAuth, getProfile);

// تعديل بيانات المستخدم الحالي
router.put("/update", requireAuth, updateProfile);

module.exports = router;
