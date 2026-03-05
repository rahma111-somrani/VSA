const User = require("../models/User");
const Message = require("../models/Message");

/* =====================================================
   GET PEERS (contacts autorisés)
   - patient ↔ medecin
   - admin يشوف الكل
===================================================== */
exports.getPeers = async (req, res) => {
  try {
    const currentUser = req.user;

    let query = { _id: { $ne: currentUser._id } };

    // Restriction حسب role (حسب cahier de charge)
    if (currentUser.role === "patient") {
      query.role = "medecin";
    } else if (currentUser.role === "medecin") {
      query.role = "patient";
    }
    // admin يشوف الجميع

    const users = await User.find(query)
      .select("nom prenom email role")
      .sort({ nom: 1, prenom: 1 });

    const peerIds = users.map((u) => u._id);

    // حساب الرسائل غير المقروءة
    const unreadCounts = await Message.aggregate([
      {
        $match: {
          receiver: currentUser._id,
          sender: { $in: peerIds },
          readAt: null,
        },
      },
      {
        $group: {
          _id: "$sender",
          count: { $sum: 1 },
        },
      },
    ]);

    const unreadMap = {};
    unreadCounts.forEach((r) => {
      unreadMap[r._id.toString()] = r.count;
    });

    return res.json({
      peers: users.map((u) => ({
        id: u._id,
        nom: u.nom,
        prenom: u.prenom,
        email: u.email,
        role: u.role,
        unreadCount: unreadMap[u._id.toString()] || 0,
      })),
    });
  } catch (err) {
    return res.status(500).json({ message: "Server error", error: String(err) });
  }
};

/* =====================================================
   GET CONVERSATION
===================================================== */
exports.getConversation = async (req, res) => {
  try {
    const currentUser = req.user;
    const { peerId } = req.params;

    const peer = await User.findById(peerId).select("nom prenom email role");
    if (!peer) {
      return res.status(404).json({ message: "User not found" });
    }

    // Vérification des rôles
    if (
      currentUser.role === "patient" &&
      peer.role !== "medecin"
    ) {
      return res.status(403).json({ message: "Accès interdit" });
    }

    if (
      currentUser.role === "medecin" &&
      peer.role !== "patient"
    ) {
      return res.status(403).json({ message: "Accès interdit" });
    }

    const messages = await Message.find({
      $or: [
        { sender: currentUser._id, receiver: peerId },
        { sender: peerId, receiver: currentUser._id },
      ],
    })
      .sort({ createdAt: 1 })
      .limit(100) // sécurité + performance
      .populate("sender", "nom prenom")
      .lean();

    return res.json({
      peer: {
        id: peer._id,
        nom: peer.nom,
        prenom: peer.prenom,
        email: peer.email,
        role: peer.role,
      },
      messages: messages.map((m) => ({
        id: m._id,
        content: m.content,
        senderId: m.sender._id.toString(),
        senderName: `${m.sender.prenom} ${m.sender.nom}`,
        createdAt: m.createdAt,
        isFromMe: m.sender._id.toString() === currentUser._id.toString(),
      })),
    });
  } catch (err) {
    return res.status(500).json({ message: "Server error", error: String(err) });
  }
};

/* =====================================================
   TOTAL UNREAD MESSAGES
===================================================== */
exports.getTotalUnread = async (req, res) => {
  try {
    const count = await Message.countDocuments({
      receiver: req.user._id,
      readAt: null,
    });

    return res.json({ totalUnread: count });
  } catch (err) {
    return res.status(500).json({ message: "Server error", error: String(err) });
  }
};

/* =====================================================
   MARK CONVERSATION AS READ
===================================================== */
exports.markConversationRead = async (req, res) => {
  try {
    const { peerId } = req.params;

    await Message.updateMany(
      {
        sender: peerId,
        receiver: req.user._id,
        readAt: null,
      },
      { $set: { readAt: new Date() } }
    );

    return res.json({ message: "Conversation marquée comme lue" });
  } catch (err) {
    return res.status(500).json({ message: "Server error", error: String(err) });
  }
};
