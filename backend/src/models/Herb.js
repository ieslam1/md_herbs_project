const mongoose = require('mongoose');

const herbSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    trim: true
  },
  scientificName: {
    type: String,
    trim: true
  },
  arabicName: {
    type: String,
    trim: true
  },
  description: {
    type: String,
    required: true
  },
  uses: [{
    condition: {
      type: String,
      required: true
    },
    description: {
      type: String,
      required: true
    },
    effectiveness: {
      type: String,
      enum: ['low', 'moderate', 'high'],
      default: 'moderate'
    }
  }],
  benefits: [String],
  sideEffects: [String],
  contraindications: [String],
  dosage: {
    adult: {
      type: String,
      required: true
    },
    children: {
      type: String
    },
    elderly: {
      type: String
    }
  },
  preparation: [{
    method: {
      type: String,
      required: true,
      enum: ['tea', 'tincture', 'powder', 'capsule', 'oil', 'topical', 'other']
    },
    instructions: {
      type: String,
      required: true
    }
  }],
  images: [String],
  categories: [{
    type: String,
    required: true
  }],
  healthConditions: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'HealthCondition'
  }],
  warnings: [String],
  interactions: [{
    substance: String,
    interaction: String,
    severity: {
      type: String,
      enum: ['mild', 'moderate', 'severe'],
      default: 'moderate'
    }
  }],
  researchLinks: [String],
  activeCompounds: [String],
  seasonality: {
    harvestSeason: String,
    availability: String
  },
  origin: String,
  status: {
    type: String,
    enum: ['draft', 'published', 'archived'],
    default: 'draft'
  },
  rating: {
    average: {
      type: Number,
      default: 0,
      min: 0,
      max: 5
    },
    count: {
      type: Number,
      default: 0
    }
  },
  views: {
    type: Number,
    default: 0
  },
  lastUpdated: {
    type: Date,
    default: Date.now
  },
  createdBy: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  }
}, {
  timestamps: true
});

// Indexes for better search performance
herbSchema.index({ name: 'text', description: 'text', arabicName: 'text' });
herbSchema.index({ categories: 1 });
herbSchema.index({ status: 1 });
herbSchema.index({ 'uses.condition': 1 });
herbSchema.index({ 'rating.average': -1 });

// Virtual for average rating calculation
herbSchema.virtual('averageRating').get(function() {
  return this.rating.count > 0 ? (this.rating.average / this.rating.count) : 0;
});

module.exports = mongoose.model('Herb', herbSchema);