require("dotenv").config();
const express = require("express");
const mongoose = require("mongoose");

// Router
const authRouter = require("./routes/authRouter");
 const userRouter = require("./routes/userRouter");
 const dmRouter = require("./routes/dmRouter");

const app = express();
app.use(express.json());

// Routes
app.use("/api/auth", authRouter);
 app.use("/api/users", userRouter);
app.use("/api/dm", dmRouter);

// Connect MongoDB
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log("MongoDB connected"))
  .catch(err => console.error(err));

// Start server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
