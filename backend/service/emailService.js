// utils/emailHelper.js
const nodemailer = require("nodemailer");

// إعداد البريد حسب DSN أو متغيرات البيئة
function getEmailConfig() {
  const mailerDsn = process.env.MAILER_DSN;

  if (mailerDsn) {
    // صيغة DSN: smtp://username:password@host:port
    const dsnMatch = mailerDsn.match(/^smtp:\/\/([^:]+):([^@]+)@([^:]+):(\d+)/);
    if (dsnMatch) {
      const [, user, pass, host, port] = dsnMatch;
      return {
        host: host,
        port: parseInt(port),
        secure: false, // TLS uses port 587
        requireTLS: true,
        auth: {
          user: decodeURIComponent(user),
          pass: decodeURIComponent(pass),
        },
      };
    }
  }

  // fallback لاستخدام Gmail
  return {
    service: "gmail",
    auth: {
      user: process.env.EMAIL_USER,
      pass: process.env.EMAIL_PASS,
    },
  };
}

// إنشاء transporter
const transporter = nodemailer.createTransport(getEmailConfig());

// دالة لإرسال OTP
exports.sendOTPEmail = async (email, otpCode) => {
  try {
    // تحديد البريد المرسل
    let fromEmail = process.env.EMAIL_USER;
    if (process.env.MAILER_DSN) {
      const dsnMatch = process.env.MAILER_DSN.match(/^smtp:\/\/([^:]+):/);
      if (dsnMatch) {
        fromEmail = decodeURIComponent(dsnMatch[1]);
      }
    }

    const mailOptions = {
      from: fromEmail,
      to: email,
      subject: "Password Reset OTP",
      html: `
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
          <h2 style="color: #333;">Password Reset Request</h2>
          <p>You requested to reset your password. Use the OTP below:</p>
          <div style="background-color: #f5f5f5; padding: 20px; text-align: center; margin: 20px 0; border-radius: 8px;">
            <h1 style="color: #000; font-size: 32px; letter-spacing: 8px; margin: 0;">${otpCode}</h1>
          </div>
          <p style="color: #666;">This code will expire in 10 minutes.</p>
          <p style="color: #666;">Ignore if you didn't request this.</p>
        </div>
      `,
    };

    await transporter.sendMail(mailOptions);
    return true;
  } catch (error) {
    console.error("Email sending error:", error);
    throw error;
  }
};
