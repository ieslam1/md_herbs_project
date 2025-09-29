const mongoose = require('mongoose');

const reviewSchema = new mongoose.Schema({
  user: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  targetType: {
    type: String,
    enum: ['product', 'doctor', 'article', 'herb'],
    required: true
  },
  targetId: {
    type: mongoose.Schema.Types.ObjectId,
    required: true,
    refPath: 'targetModel'
  },
  targetModel: {
    type: String,
    enum: ['Product', 'User', 'Article', 'Herb'],
    required: true
  },
  rating: {
    type: Number,
    required: true,
    min: 1,
    max: 5
  },
  title: {
    type: String,
    trim: true
  },
  comment: {
    type: String,
    required: true,
    trim: true
  },
  pros: [String],
  cons: [String],
  verified: {
    type: Boolean,
    default: false
  },
  helpful: [{
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User'
    },
    isHelpful: {
      type: Boolean,
      required: true
    },
    createdAt: {
      type: Date,
      default: Date.now
    }
  }],
  images: [String],
  status: {
    type: String,
    enum: ['pending', 'approved', 'rejected', 'hidden'],
    default: 'pending'
  },
  moderationNotes: String,
  // For product reviews
  purchaseVerified: {
    type: Boolean,
    default: false
  },
  orderId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Order'
  },
  // For doctor reviews
  appointmentId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Appointment'
  },
  // Review metrics
  metrics: {
    helpfulCount: {
      type: Number,
      default: 0
    },
    notHelpfulCount: {
      type: Number,
      default: 0
    },
    totalVotes: {
      type: Number,
      default: 0
    },
    helpfulRatio: {
      type: Number,
      default: 0
    }
  }
}, {
  timestamps: true
});

// Compound indexes for better query performance
reviewSchema.index({ targetType: 1, targetId: 1 });
reviewSchema.index({ user: 1, targetType: 1, targetId: 1 }, { unique: true }); // Prevent duplicate reviews
reviewSchema.index({ status: 1, createdAt: -1 });
reviewSchema.index({ rating: 1 });
reviewSchema.index({ verified: 1 });

// Pre-save middleware to update metrics
reviewSchema.pre('save', function(next) {
  const helpfulCount = this.helpful.filter(h => h.isHelpful).length;
  const notHelpfulCount = this.helpful.filter(h => !h.isHelpful).length;
  const totalVotes = helpfulCount + notHelpfulCount;

  this.metrics = {
    helpfulCount,
    notHelpfulCount,
    totalVotes,
    helpfulRatio: totalVotes > 0 ? (helpfulCount / totalVotes) * 100 : 0
  };

  next();
});

// Method to add helpful vote
reviewSchema.methods.addHelpfulVote = function(userId, isHelpful) {
  // Remove existing vote from this user if any
  this.helpful = this.helpful.filter(h => h.user.toString() !== userId.toString());

  // Add new vote
  this.helpful.push({
    user: userId,
    isHelpful
  });

  return this.save();
};

// Virtual for overall helpfulness score
reviewSchema.virtual('helpfulnessScore').get(function() {
  if (this.metrics.totalVotes === 0) return 0;
  return this.metrics.helpfulRatio;
});

module.exports = mongoose.model('Review', reviewSchema);