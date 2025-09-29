const nodemailer = require('nodemailer');

// Create transporter
const createTransporter = () => {
  // Use different configurations based on environment
  if (process.env.NODE_ENV === 'production') {
    // Production configuration (e.g., SendGrid, AWS SES, etc.)
    return nodemailer.createTransporter({
      service: 'gmail', // or your preferred service
      auth: {
        user: process.env.EMAIL_USER,
        pass: process.env.EMAIL_PASS
      }
    });
  } else {
    // Development configuration (Ethereal Email for testing)
    return nodemailer.createTransporter({
      host: 'smtp.ethereal.email',
      port: 587,
      auth: {
        user: 'ethereal.user@ethereal.email',
        pass: 'ethereal.pass'
      }
    });
  }
};

// Send email function
const sendEmail = async ({ to, subject, text, html, attachments = [] }) => {
  try {
    const transporter = createTransporter();

    const mailOptions = {
      from: {
        name: 'MD Herbs',
        address: process.env.EMAIL_FROM || 'noreply@md-herbs.com'
      },
      to,
      subject,
      text,
      html,
      attachments
    };

    const result = await transporter.sendMail(mailOptions);

    console.log('Email sent successfully:', result.messageId);

    // In development, show preview URL
    if (process.env.NODE_ENV !== 'production') {
      console.log('Preview URL:', nodemailer.getTestMessageUrl(result));
    }

    return result;
  } catch (error) {
    console.error('Error sending email:', error);
    throw error;
  }
};

// Email templates
const emailTemplates = {
  welcome: (userName) => ({
    subject: 'Welcome to MD Herbs!',
    html: `
      <div style="font-family: 'Inter', Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; color: #2C3A34;">
        <div style="text-align: center; margin-bottom: 30px;">
          <h1 style="color: #2C3A34; margin: 0;">Welcome to MD Herbs</h1>
          <p style="color: #666; margin: 10px 0;">Natural healing, modern approach</p>
        </div>

        <div style="background: #f8f9fa; padding: 30px; border-radius: 10px; margin-bottom: 30px;">
          <h2 style="color: #2C3A34; margin-top: 0;">Hi ${userName}!</h2>
          <p style="line-height: 1.6; margin-bottom: 20px;">
            Welcome to MD Herbs, your trusted companion for natural healing and herbal medicine.
            We're excited to have you join our community of wellness enthusiasts.
          </p>
          <p style="line-height: 1.6; margin-bottom: 20px;">
            With MD Herbs, you can:
          </p>
          <ul style="line-height: 1.8; margin-bottom: 20px;">
            <li>Explore our comprehensive herb database</li>
            <li>Book consultations with certified herbal practitioners</li>
            <li>Shop for high-quality herbal products</li>
            <li>Read educational articles about natural medicine</li>
          </ul>
        </div>

        <div style="text-align: center; margin: 30px 0;">
          <a href="${process.env.CLIENT_URL}"
             style="background-color: #2C3A34; color: white; padding: 15px 30px; text-decoration: none; border-radius: 8px; display: inline-block; font-weight: 600;">
            Explore MD Herbs
          </a>
        </div>

        <div style="text-align: center; color: #666; font-size: 14px; border-top: 1px solid #eee; padding-top: 20px; margin-top: 30px;">
          <p>Best regards,<br>The MD Herbs Team</p>
        </div>
      </div>
    `
  }),

  appointmentConfirmation: (patientName, doctorName, date, time) => ({
    subject: 'Appointment Confirmed - MD Herbs',
    html: `
      <div style="font-family: 'Inter', Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; color: #2C3A34;">
        <div style="text-align: center; margin-bottom: 30px;">
          <h1 style="color: #2C3A34; margin: 0;">Appointment Confirmed</h1>
        </div>

        <div style="background: #f8f9fa; padding: 30px; border-radius: 10px; margin-bottom: 30px;">
          <h2 style="color: #2C3A34; margin-top: 0;">Hi ${patientName}!</h2>
          <p style="line-height: 1.6; margin-bottom: 20px;">
            Your appointment has been confirmed. Here are the details:
          </p>

          <div style="background: white; padding: 20px; border-radius: 8px; margin: 20px 0; border-left: 4px solid #2C3A34;">
            <h3 style="margin: 0 0 15px 0; color: #2C3A34;">Appointment Details</h3>
            <p><strong>Doctor:</strong> ${doctorName}</p>
            <p><strong>Date:</strong> ${date}</p>
            <p><strong>Time:</strong> ${time}</p>
          </div>

          <p style="line-height: 1.6; margin-bottom: 20px;">
            Please arrive 10 minutes early for your appointment. If you need to reschedule,
            please do so at least 24 hours in advance.
          </p>
        </div>

        <div style="text-align: center; margin: 30px 0;">
          <a href="${process.env.CLIENT_URL}/appointments"
             style="background-color: #2C3A34; color: white; padding: 15px 30px; text-decoration: none; border-radius: 8px; display: inline-block; font-weight: 600;">
            View Appointment
          </a>
        </div>
      </div>
    `
  }),

  orderConfirmation: (customerName, orderNumber, total) => ({
    subject: `Order Confirmation #${orderNumber} - MD Herbs`,
    html: `
      <div style="font-family: 'Inter', Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; color: #2C3A34;">
        <div style="text-align: center; margin-bottom: 30px;">
          <h1 style="color: #2C3A34; margin: 0;">Order Confirmed</h1>
        </div>

        <div style="background: #f8f9fa; padding: 30px; border-radius: 10px; margin-bottom: 30px;">
          <h2 style="color: #2C3A34; margin-top: 0;">Thank you, ${customerName}!</h2>
          <p style="line-height: 1.6; margin-bottom: 20px;">
            We have received your order and it is being processed. Here are your order details:
          </p>

          <div style="background: white; padding: 20px; border-radius: 8px; margin: 20px 0; border-left: 4px solid #2C3A34;">
            <h3 style="margin: 0 0 15px 0; color: #2C3A34;">Order Details</h3>
            <p><strong>Order Number:</strong> ${orderNumber}</p>
            <p><strong>Total:</strong> ${total}</p>
          </div>

          <p style="line-height: 1.6; margin-bottom: 20px;">
            You will receive a shipping confirmation email once your order has been dispatched.
          </p>
        </div>

        <div style="text-align: center; margin: 30px 0;">
          <a href="${process.env.CLIENT_URL}/orders/${orderNumber}"
             style="background-color: #2C3A34; color: white; padding: 15px 30px; text-decoration: none; border-radius: 8px; display: inline-block; font-weight: 600;">
            Track Order
          </a>
        </div>
      </div>
    `
  })
};

// Specific email functions
const sendWelcomeEmail = async (user) => {
  const template = emailTemplates.welcome(user.fullName);
  return sendEmail({
    to: user.email,
    ...template
  });
};

const sendAppointmentConfirmation = async (appointment, patient, doctor) => {
  const template = emailTemplates.appointmentConfirmation(
    patient.fullName,
    doctor.fullName,
    appointment.date.toLocaleDateString(),
    `${appointment.timeSlot.start} - ${appointment.timeSlot.end}`
  );

  return sendEmail({
    to: patient.email,
    ...template
  });
};

const sendOrderConfirmation = async (order, customer) => {
  const template = emailTemplates.orderConfirmation(
    customer.fullName,
    order.orderNumber,
    `${order.pricing.total} ${order.pricing.currency}`
  );

  return sendEmail({
    to: customer.email,
    ...template
  });
};

module.exports = {
  sendEmail,
  sendWelcomeEmail,
  sendAppointmentConfirmation,
  sendOrderConfirmation,
  emailTemplates
};