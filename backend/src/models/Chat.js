const mongoose = require('mongoose');

const chatSchema = new mongoose.Schema({
  appointment: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Appointment',
    required: true
  },
  participants: [{
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true
    },
    role: {
      type: String,
      enum: ['patient', 'doctor'],
      required: true
    },
    joinedAt: {
      type: Date,
      default: Date.now
    },
    lastSeen: {
      type: Date,
      default: Date.now
    }
  }],
  messages: [{
    sender: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true
    },
    content: {
      text: String,
      type: {
        type: String,
        enum: ['text', 'image', 'file', 'prescription', 'system'],
        default: 'text'
      }
    },
    attachments: [{
      type: {
        type: String,
        enum: ['image', 'document', 'prescription']
      },
      url: String,
      filename: String,
      size: Number
    }],
    timestamp: {
      type: Date,
      default: Date.now
    },
    edited: {
      type: Boolean,
      default: false
    },
    editedAt: Date,
    readBy: [{
      user: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User'
      },
      readAt: {
        type: Date,
        default: Date.now
      }
    }],
    isSystemMessage: {
      type: Boolean,
      default: false
    }
  }],
  status: {
    type: String,
    enum: ['active', 'ended', 'archived'],
    default: 'active'
  },
  startedAt: {
    type: Date,
    default: Date.now
  },
  endedAt: Date,
  metadata: {
    totalMessages: {
      type: Number,
      default: 0
    },
    lastActivity: {
      type: Date,
      default: Date.now
    }
  }
}, {
  timestamps: true
});

// Indexes for better query performance
chatSchema.index({ appointment: 1 });
chatSchema.index({ 'participants.user': 1 });
chatSchema.index({ status: 1 });
chatSchema.index({ 'messages.timestamp': -1 });

// Pre-save middleware to update metadata
chatSchema.pre('save', function(next) {
  this.metadata.totalMessages = this.messages.length;
  if (this.messages.length > 0) {
    this.metadata.lastActivity = this.messages[this.messages.length - 1].timestamp;
  }
  next();
});

// Method to add a message
chatSchema.methods.addMessage = function(senderId, content, attachments = []) {
  const message = {
    sender: senderId,
    content,
    attachments,
    timestamp: new Date()
  };

  this.messages.push(message);
  this.metadata.lastActivity = new Date();
  return this.save();
};

// Method to mark messages as read
chatSchema.methods.markAsRead = function(userId) {
  this.messages.forEach(message => {
    const hasRead = message.readBy.some(read => read.user.toString() === userId.toString());
    if (!hasRead) {
      message.readBy.push({ user: userId });
    }
  });

  // Update participant's last seen
  const participant = this.participants.find(p => p.user.toString() === userId.toString());
  if (participant) {
    participant.lastSeen = new Date();
  }

  return this.save();
};

// Method to get unread count for a user
chatSchema.methods.getUnreadCount = function(userId) {
  return this.messages.filter(message => {
    return message.sender.toString() !== userId.toString() &&
           !message.readBy.some(read => read.user.toString() === userId.toString());
  }).length;
};

module.exports = mongoose.model('Chat', chatSchema);