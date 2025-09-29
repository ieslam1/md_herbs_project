const mongoose = require('mongoose');

const productSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    trim: true
  },
  description: {
    type: String,
    required: true
  },
  shortDescription: {
    type: String,
    required: true,
    trim: true
  },
  sku: {
    type: String,
    required: true,
    unique: true,
    trim: true
  },
  barcode: {
    type: String,
    trim: true
  },
  category: {
    type: String,
    required: true
  },
  subCategory: {
    type: String
  },
  brand: {
    type: String,
    required: true
  },
  manufacturer: {
    type: String,
    required: true
  },
  price: {
    regular: {
      type: Number,
      required: true,
      min: 0
    },
    sale: {
      type: Number,
      min: 0
    },
    currency: {
      type: String,
      default: 'JOD'
    }
  },
  inventory: {
    quantity: {
      type: Number,
      required: true,
      min: 0
    },
    lowStockThreshold: {
      type: Number,
      default: 10
    },
    inStock: {
      type: Boolean,
      default: true
    },
    trackQuantity: {
      type: Boolean,
      default: true
    }
  },
  images: [{
    url: {
      type: String,
      required: true
    },
    alt: String,
    isPrimary: {
      type: Boolean,
      default: false
    }
  }],
  specifications: {
    weight: {
      value: Number,
      unit: {
        type: String,
        enum: ['g', 'kg', 'ml', 'l', 'oz', 'lb']
      }
    },
    dimensions: {
      length: Number,
      width: Number,
      height: Number,
      unit: {
        type: String,
        enum: ['cm', 'in', 'm'],
        default: 'cm'
      }
    },
    volume: {
      value: Number,
      unit: {
        type: String,
        enum: ['ml', 'l', 'fl oz']
      }
    }
  },
  ingredients: [{
    name: {
      type: String,
      required: true
    },
    percentage: Number,
    isActive: {
      type: Boolean,
      default: false
    }
  }],
  relatedHerbs: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Herb'
  }],
  usage: {
    instructions: {
      type: String,
      required: true
    },
    dosage: String,
    frequency: String,
    duration: String
  },
  warnings: [String],
  contraindications: [String],
  sideEffects: [String],
  storage: {
    conditions: String,
    temperature: String,
    humidity: String,
    expiryDate: Date
  },
  certifications: [{
    name: String,
    authority: String,
    certificateNumber: String,
    validUntil: Date
  }],
  tags: [String],
  seo: {
    metaTitle: String,
    metaDescription: String,
    keywords: [String]
  },
  status: {
    type: String,
    enum: ['draft', 'published', 'discontinued', 'out_of_stock'],
    default: 'draft'
  },
  featured: {
    type: Boolean,
    default: false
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
  sales: {
    totalSold: {
      type: Number,
      default: 0
    },
    totalRevenue: {
      type: Number,
      default: 0
    }
  },
  shipping: {
    weight: {
      type: Number,
      required: true
    },
    weightUnit: {
      type: String,
      enum: ['g', 'kg', 'lb', 'oz'],
      default: 'g'
    },
    freeShipping: {
      type: Boolean,
      default: false
    },
    shippingClass: String
  },
  supplier: {
    name: String,
    contactInfo: {
      email: String,
      phone: String,
      address: String
    },
    supplierCode: String
  },
  createdBy: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  lastModified: {
    type: Date,
    default: Date.now
  }
}, {
  timestamps: true
});

// Indexes for better search and query performance
productSchema.index({ name: 'text', description: 'text', shortDescription: 'text' });
productSchema.index({ sku: 1 });
productSchema.index({ category: 1, subCategory: 1 });
productSchema.index({ status: 1 });
productSchema.index({ featured: 1, status: 1 });
productSchema.index({ 'price.regular': 1 });
productSchema.index({ 'rating.average': -1 });
productSchema.index({ 'inventory.quantity': 1 });
productSchema.index({ tags: 1 });

// Virtual for sale percentage
productSchema.virtual('salePercentage').get(function() {
  if (this.price.sale && this.price.regular) {
    return Math.round(((this.price.regular - this.price.sale) / this.price.regular) * 100);
  }
  return 0;
});

// Virtual for current price
productSchema.virtual('currentPrice').get(function() {
  return this.price.sale || this.price.regular;
});

// Virtual for low stock status
productSchema.virtual('isLowStock').get(function() {
  return this.inventory.quantity <= this.inventory.lowStockThreshold;
});

// Pre-save middleware to update stock status
productSchema.pre('save', function(next) {
  this.inventory.inStock = this.inventory.quantity > 0;
  this.lastModified = new Date();
  next();
});

// Method to update inventory after purchase
productSchema.methods.updateInventory = function(quantitySold, revenue) {
  this.inventory.quantity -= quantitySold;
  this.sales.totalSold += quantitySold;
  this.sales.totalRevenue += revenue;
  this.inventory.inStock = this.inventory.quantity > 0;
  return this.save();
};

module.exports = mongoose.model('Product', productSchema);