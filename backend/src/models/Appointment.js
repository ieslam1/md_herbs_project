const mongoose = require('mongoose');

const appointmentSchema = new mongoose.Schema({
  patient: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  doctor: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  type: {
    type: String,
    enum: ['online', 'offline'],
    required: true
  },
  date: {
    type: Date,
    required: true
  },
  timeSlot: {
    start: {
      type: String,
      required: true
    },
    end: {
      type: String,
      required: true
    }
  },
  duration: {
    type: Number,
    default: 60,
    min: 15,
    max: 180
  },
  status: {
    type: String,
    enum: ['pending', 'confirmed', 'cancelled', 'completed', 'no_show'],
    default: 'pending'
  },
  reason: {
    type: String,
    required: true,
    trim: true
  },
  symptoms: [String],
  urgency: {
    type: String,
    enum: ['low', 'medium', 'high'],
    default: 'medium'
  },
  patientNotes: {
    type: String,
    trim: true
  },
  doctorNotes: {
    type: String,
    trim: true
  },
  prescription: [{
    herb: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Herb'
    },
    herbName: String,
    dosage: String,
    frequency: String,
    duration: String,
    instructions: String,
    warnings: String
  }],
  recommendations: [{
    type: String,
    trim: true
  }],
  followUpRequired: {
    type: Boolean,
    default: false
  },
  followUpDate: {
    type: Date
  },
  meetingLink: {
    type: String,
    required: function() {
      return this.type === 'online';
    }
  },
  location: {
    address: String,
    city: String,
    coordinates: {
      latitude: Number,
      longitude: Number
    },
    required: function() {
      return this.type === 'offline';
    }
  },
  fee: {
    amount: {
      type: Number,
      required: true
    },
    currency: {
      type: String,
      default: 'JOD'
    },
    paymentStatus: {
      type: String,
      enum: ['pending', 'paid', 'refunded', 'failed'],
      default: 'pending'
    },
    paymentMethod: String,
    transactionId: String
  },
  cancellation: {
    cancelledBy: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User'
    },
    reason: String,
    cancelledAt: Date,
    refundStatus: {
      type: String,
      enum: ['not_applicable', 'pending', 'processed', 'failed'],
      default: 'not_applicable'
    }
  },
  rating: {
    patientRating: {
      score: {
        type: Number,
        min: 1,
        max: 5
      },
      comment: String,
      ratedAt: Date
    },
    doctorRating: {
      score: {
        type: Number,
        min: 1,
        max: 5
      },
      comment: String,
      ratedAt: Date
    }
  },
  reminders: [{
    type: {
      type: String,
      enum: ['email', 'sms', 'push'],
      required: true
    },
    sentAt: Date,
    status: {
      type: String,
      enum: ['pending', 'sent', 'failed'],
      default: 'pending'
    }
  }],
  chatEnabled: {
    type: Boolean,
    default: true
  }
}, {
  timestamps: true
});

// Indexes for better query performance
appointmentSchema.index({ patient: 1, date: -1 });
appointmentSchema.index({ doctor: 1, date: -1 });
appointmentSchema.index({ date: 1, status: 1 });
appointmentSchema.index({ status: 1 });
appointmentSchema.index({ type: 1 });

// Validate appointment time is in the future
appointmentSchema.pre('validate', function(next) {
  if (this.isNew && this.date < new Date()) {
    this.invalidate('date', 'Appointment date must be in the future');
  }
  next();
});

// Virtual for appointment duration in minutes
appointmentSchema.virtual('durationMinutes').get(function() {
  return this.duration;
});

// Method to check if appointment can be cancelled
appointmentSchema.methods.canBeCancelled = function() {
  const now = new Date();
  const appointmentTime = new Date(this.date);
  const timeDifference = appointmentTime.getTime() - now.getTime();
  const hoursUntilAppointment = timeDifference / (1000 * 3600);

  return hoursUntilAppointment >= 24 && ['pending', 'confirmed'].includes(this.status);
};

// Method to check if appointment can be rescheduled
appointmentSchema.methods.canBeRescheduled = function() {
  return this.canBeCancelled();
};

module.exports = mongoose.model('Appointment', appointmentSchema);