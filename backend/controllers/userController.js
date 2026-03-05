const User = require("../models/User");

// عرض الملف الشخصي
exports.getProfile = async (req, res) => {
  try {
    const user = await User.findById(req.user._id).select("-password");
    if (!user) return res.status(404).json({ message: "المستخدم غير موجود" });

    return res.json({
      user: { id: user._id, nom: user.nom, prenom: user.prenom, age: user.age, email: user.email }
    });
  } catch (err) {
    return res.status(500).json({ message: "خطأ في السيرفر", error: err.message });
  }
};

// تحديث الملف الشخصي
exports.updateProfile = async (req, res) => {
  try {
    const { nom, prenom, age } = req.body;
    if (!nom || !prenom || !age) return res.status(400).json({ message: "الرجاء ملء كل الحقول" });

    const user = await User.findById(req.user._id);
    if (!user) return res.status(404).json({ message: "المستخدم غير موجود" });

    user.nom = nom;
    user.prenom = prenom;
    user.age = age;
    await user.save();

    return res.json({
      message: "تم تحديث الملف الشخصي بنجاح",
      user: { id: user._id, nom: user.nom, prenom: user.prenom, age: user.age, email: user.email }
    });
  } catch (err) {
    return res.status(500).json({ message: "خطأ في السيرفر", error: err.message });
  }
};

// جلب كل المستخدمين
exports.getAllUsers = async (req, res) => {
  try {
    const users = await User.find().select("-password").sort({ nom: 1 });
    return res.json(
      users.map(u => ({ id: u._id, nom: u.nom, prenom: u.prenom, age: u.age, email: u.email }))
    );
  } catch (err) {
    return res.status(500).json({ message: "خطأ في السيرفر", error: err.message });
  }
};
