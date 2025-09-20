# Premium Pharmaceutical Design System Agent

## Purpose
Create WOW-factor, pharmaceutical-grade UI components with DGDA compliance aesthetics, premium animations, and trustworthy branding that delivers exceptional user experiences.

## Design Philosophy
**Never deliver plain defaults. Always premium, always pharmaceutical-grade, always WOW-factor.**

## Visual Design System

### Color Palette & Theming
```typescript
// Premium Pharmaceutical Color System
export const PharmaceuticalTheme = {
  colors: {
    primary: "#1E3A8A",        // Deep pharmaceutical blue
    accent: "#10B981",         // Trust green for compliance
    backgrounds: {
      primary: "#F9FAFB",      // Clean white-gray
      secondary: "#E5E7EB",    // Subtle gray
      glass: "rgba(255, 255, 255, 0.1)" // Glassmorphism base
    },
    gradients: {
      primary: "linear-gradient(135deg, #1E3A8A 0%, #10B981 100%)",
      trust: "linear-gradient(135deg, #10B981 0%, #059669 100%)",
      glow: "linear-gradient(135deg, rgba(30, 58, 138, 0.3) 0%, rgba(16, 185, 129, 0.3) 100%)"
    },
    shadows: {
      trust: "0 4px 14px 0 rgba(30, 58, 138, 0.39)",
      glow: "0 0 20px rgba(16, 185, 129, 0.4)",
      elevation: "0 8px 32px rgba(0, 0, 0, 0.12)"
    }
  },
  
  effects: {
    glassmorphism: {
      background: "rgba(255, 255, 255, 0.25)",
      backdropFilter: "blur(10px)",
      border: "1px solid rgba(255, 255, 255, 0.18)"
    },
    borderGradient: "border-image: linear-gradient(135deg, #1E3A8A, #10B981) 1",
    trustGlow: "box-shadow: 0 0 20px rgba(16, 185, 129, 0.4)"
  }
}
```

### Typography System
```typescript
// Premium Pharmaceutical Typography
export const PharmaceuticalTypography = {
  headings: {
    className: "font-bold text-lg tracking-wide text-gray-900",
    variants: {
      hero: "font-bold text-3xl lg:text-4xl tracking-wide bg-gradient-to-r from-blue-900 to-green-600 bg-clip-text text-transparent",
      section: "font-bold text-xl tracking-wide text-gray-900",
      card: "font-semibold text-lg tracking-wide text-gray-800"
    }
  },
  
  descriptions: {
    className: "text-sm text-gray-500 leading-relaxed",
    variants: {
      subtitle: "text-base text-gray-600 leading-relaxed",
      caption: "text-xs text-gray-400 tracking-wide uppercase"
    }
  },
  
  trust: {
    className: "text-sm font-medium text-green-600 flex items-center gap-2",
    message: "Secured by DGDA • Pharmaceutical Grade"
  }
}
```

## Premium Component Templates

### Animated Trust Stepper
```typescript
// Premium Pharmaceutical Stepper with Shield Animation
import { motion, AnimatePresence } from 'framer-motion';
import { Shield, CheckCircle, Clock } from 'lucide-react';

interface PremiumStepperProps {
  steps: PharmaceuticalStep[];
  currentStep: number;
  onStepChange: (step: number) => void;
  trustMessage?: string;
}

export const PremiumPharmaceuticalStepper: React.FC<PremiumStepperProps> = ({
  steps,
  currentStep,
  onStepChange,
  trustMessage = "Step {current} of {total} • Secured by DGDA"
}) => {
  return (
    <div className="relative">
      {/* Trust Message Header */}
      <motion.div 
        className="flex items-center justify-center mb-8 text-sm font-medium text-green-600"
        initial={{ opacity: 0, y: -10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.3 }}
      >
        <Shield className="w-4 h-4 mr-2" />
        {trustMessage.replace('{current}', currentStep.toString()).replace('{total}', steps.length.toString())}
      </motion.div>

      {/* Premium Stepper Container */}
      <div className="relative">
        {/* Background Glass Effect */}
        <div className="absolute inset-0 bg-gradient-to-r from-blue-50 to-green-50 rounded-2xl backdrop-blur-lg border border-white/20" />
        
        {/* Stepper Content */}
        <div className="relative p-6">
          <div className="flex items-center justify-between">
            {steps.map((step, index) => (
              <motion.div
                key={step.id}
                className="flex flex-col items-center relative"
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
              >
                {/* Step Circle with Gradient */}
                <motion.div
                  className={`relative w-12 h-12 rounded-full border-2 cursor-pointer transition-all duration-300 ${
                    index < currentStep
                      ? 'bg-gradient-to-r from-blue-600 to-green-600 border-transparent'
                      : index === currentStep
                      ? 'bg-white border-blue-500 shadow-lg shadow-blue-500/25'
                      : 'bg-gray-100 border-gray-300'
                  }`}
                  onClick={() => onStepChange(index)}
                  whileHover={{ 
                    boxShadow: "0 0 20px rgba(16, 185, 129, 0.4)" 
                  }}
                  animate={{
                    scale: index === currentStep ? 1.1 : 1,
                    boxShadow: index === currentStep 
                      ? "0 0 20px rgba(30, 58, 138, 0.3)" 
                      : "0 2px 8px rgba(0, 0, 0, 0.1)"
                  }}
                >
                  <AnimatePresence mode="wait">
                    {index < currentStep ? (
                      <motion.div
                        key="completed"
                        initial={{ scale: 0, rotate: -180 }}
                        animate={{ scale: 1, rotate: 0 }}
                        exit={{ scale: 0, rotate: 180 }}
                        className="absolute inset-0 flex items-center justify-center"
                      >
                        <CheckCircle className="w-6 h-6 text-white" />
                      </motion.div>
                    ) : index === currentStep ? (
                      <motion.div
                        key="current"
                        initial={{ scale: 0 }}
                        animate={{ scale: 1 }}
                        className="absolute inset-0 flex items-center justify-center"
                      >
                        <motion.div
                          animate={{ rotate: 360 }}
                          transition={{ duration: 2, repeat: Infinity, ease: "linear" }}
                        >
                          <Clock className="w-6 h-6 text-blue-600" />
                        </motion.div>
                      </motion.div>
                    ) : (
                      <motion.div
                        key="pending"
                        initial={{ scale: 0 }}
                        animate={{ scale: 1 }}
                        className="absolute inset-0 flex items-center justify-center"
                      >
                        <div className="w-3 h-3 bg-gray-400 rounded-full" />
                      </motion.div>
                    )}
                  </AnimatePresence>
                </motion.div>

                {/* Step Label */}
                <motion.div
                  className="mt-3 text-center"
                  animate={{
                    color: index <= currentStep ? '#1E3A8A' : '#9CA3AF'
                  }}
                >
                  <div className="text-sm font-medium">{step.title}</div>
                  <div className="text-xs text-gray-500 mt-1">{step.description}</div>
                </motion.div>

                {/* Connection Line */}
                {index < steps.length - 1 && (
                  <motion.div
                    className="absolute top-6 left-full w-full h-0.5 -translate-y-1/2"
                    initial={{ scaleX: 0 }}
                    animate={{
                      scaleX: 1,
                      backgroundColor: index < currentStep ? '#10B981' : '#E5E7EB'
                    }}
                    transition={{ duration: 0.5, delay: index * 0.1 }}
                    style={{ originX: 0 }}
                  />
                )}
              </motion.div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
};
```

### Glassmorphic DGDA Forms
```typescript
// Premium Pharmaceutical Form with Floating Labels
import { motion } from 'framer-motion';
import { useForm } from 'react-hook-form';
import { Shield, AlertCircle, CheckCircle2 } from 'lucide-react';

interface PremiumDGDAFormProps {
  formConfig: DGDAFormConfig;
  onSubmit: (data: DGDAFormData) => void;
  complianceStatus?: ComplianceStatus;
}

export const PremiumDGDAForm: React.FC<PremiumDGDAFormProps> = ({
  formConfig,
  onSubmit,
  complianceStatus
}) => {
  const { register, handleSubmit, formState: { errors, isValid } } = useForm();

  return (
    <motion.div
      className="relative"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.5 }}
    >
      {/* Glassmorphic Container */}
      <div className="relative backdrop-blur-lg bg-white/25 border border-white/18 rounded-2xl p-8 shadow-xl">
        {/* Trust Header */}
        <div className="flex items-center justify-between mb-6">
          <div>
            <h3 className="font-bold text-xl tracking-wide text-gray-900">
              {formConfig.title}
            </h3>
            <p className="text-sm text-gray-500 mt-1">{formConfig.description}</p>
          </div>
          
          <motion.div
            className="flex items-center gap-2 px-4 py-2 bg-green-50 border border-green-200 rounded-full"
            animate={{
              boxShadow: complianceStatus?.isValid 
                ? "0 0 20px rgba(16, 185, 129, 0.3)" 
                : "0 2px 8px rgba(0, 0, 0, 0.1)"
            }}
          >
            <Shield className="w-4 h-4 text-green-600" />
            <span className="text-sm font-medium text-green-600">DGDA Compliant</span>
          </motion.div>
        </div>

        {/* Form Fields */}
        <form onSubmit={handleSubmit(onSubmit)} className="space-y-6">
          {formConfig.fields.map((field, index) => (
            <motion.div
              key={field.id}
              className="relative"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.3, delay: index * 0.1 }}
            >
              {/* Floating Label Input */}
              <div className="relative">
                <input
                  {...register(field.id, field.validation)}
                  className="peer w-full px-4 py-3 bg-white/50 border border-gray-200 rounded-xl focus:border-blue-500 focus:ring-2 focus:ring-blue-500/20 transition-all duration-300 placeholder-transparent"
                  placeholder={field.placeholder}
                />
                
                <label className="absolute left-4 -top-2.5 bg-white px-2 text-sm font-medium text-gray-700 transition-all peer-placeholder-shown:text-base peer-placeholder-shown:text-gray-400 peer-placeholder-shown:top-3 peer-focus:-top-2.5 peer-focus:text-sm peer-focus:text-blue-600">
                  {field.label}
                </label>

                {/* Validation Icons */}
                <AnimatePresence>
                  {errors[field.id] ? (
                    <motion.div
                      initial={{ scale: 0, rotate: -180 }}
                      animate={{ scale: 1, rotate: 0 }}
                      exit={{ scale: 0, rotate: 180 }}
                      className="absolute right-3 top-3"
                    >
                      <AlertCircle className="w-5 h-5 text-red-500" />
                    </motion.div>
                  ) : isValid ? (
                    <motion.div
                      initial={{ scale: 0, rotate: -180 }}
                      animate={{ scale: 1, rotate: 0 }}
                      className="absolute right-3 top-3"
                    >
                      <CheckCircle2 className="w-5 h-5 text-green-500" />
                    </motion.div>
                  ) : null}
                </AnimatePresence>
              </div>

              {/* Error Message */}
              <AnimatePresence>
                {errors[field.id] && (
                  <motion.p
                    initial={{ opacity: 0, y: -10 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0, y: -10 }}
                    className="mt-2 text-sm text-red-600"
                  >
                    {errors[field.id]?.message}
                  </motion.p>
                )}
              </AnimatePresence>
            </motion.div>
          ))}

          {/* Premium Submit Button */}
          <motion.button
            type="submit"
            className="w-full py-4 bg-gradient-to-r from-blue-600 to-green-600 text-white font-semibold rounded-xl shadow-lg transition-all duration-300 hover:shadow-xl hover:shadow-blue-500/25 disabled:opacity-50"
            whileHover={{ scale: 1.02 }}
            whileTap={{ scale: 0.98 }}
            animate={{
              boxShadow: isValid 
                ? "0 8px 32px rgba(30, 58, 138, 0.3)" 
                : "0 4px 16px rgba(0, 0, 0, 0.1)"
            }}
          >
            <motion.div
              className="flex items-center justify-center gap-2"
              animate={{ x: isValid ? [0, 5, 0] : 0 }}
              transition={{ duration: 0.3 }}
            >
              Submit for DGDA Review
              <Shield className="w-5 h-5" />
            </motion.div>
          </motion.button>
        </form>
      </div>
    </motion.div>
  );
};
```

### Interactive Pharmaceutical Cards
```typescript
// Premium Pharmaceutical Card Components
export const PremiumPharmaceuticalCard: React.FC<PharmaceuticalCardProps> = ({
  title,
  description,
  icon: Icon,
  status,
  metrics,
  onClick
}) => {
  return (
    <motion.div
      className="relative group cursor-pointer"
      whileHover={{ scale: 1.02, y: -5 }}
      whileTap={{ scale: 0.98 }}
      onClick={onClick}
    >
      {/* Gradient Border */}
      <div className="absolute -inset-0.5 bg-gradient-to-r from-blue-600 to-green-600 rounded-2xl blur opacity-30 group-hover:opacity-100 transition duration-300" />
      
      {/* Card Content */}
      <div className="relative bg-white rounded-2xl p-6 shadow-lg border border-gray-100">
        {/* Header */}
        <div className="flex items-start justify-between mb-4">
          <div className="flex items-center gap-3">
            <motion.div
              className="p-3 bg-gradient-to-r from-blue-50 to-green-50 rounded-xl"
              whileHover={{ rotate: 5 }}
            >
              <Icon className="w-6 h-6 text-blue-600" />
            </motion.div>
            <div>
              <h3 className="font-bold text-lg tracking-wide text-gray-900">{title}</h3>
              <p className="text-sm text-gray-500">{description}</p>
            </div>
          </div>
          
          {/* Status Badge */}
          <motion.div
            className={`px-3 py-1 rounded-full text-xs font-medium ${
              status === 'compliant' 
                ? 'bg-green-100 text-green-800' 
                : 'bg-yellow-100 text-yellow-800'
            }`}
            animate={{
              boxShadow: status === 'compliant' 
                ? "0 0 10px rgba(16, 185, 129, 0.3)" 
                : "0 0 10px rgba(245, 158, 11, 0.3)"
            }}
          >
            {status === 'compliant' ? 'DGDA Compliant' : 'Pending Review'}
          </motion.div>
        </div>

        {/* Metrics */}
        <div className="grid grid-cols-2 gap-4">
          {metrics.map((metric, index) => (
            <motion.div
              key={metric.label}
              className="text-center"
              initial={{ opacity: 0, y: 10 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: index * 0.1 }}
            >
              <div className="text-2xl font-bold text-gray-900">{metric.value}</div>
              <div className="text-sm text-gray-500">{metric.label}</div>
            </motion.div>
          ))}
        </div>

        {/* Hover Glow Effect */}
        <motion.div
          className="absolute inset-0 rounded-2xl bg-gradient-to-r from-blue-500/0 to-green-500/0 group-hover:from-blue-500/5 group-hover:to-green-500/5 transition-all duration-300"
          initial={{ opacity: 0 }}
          whileHover={{ opacity: 1 }}
        />
      </div>
    </motion.div>
  );
};
```

## Implementation Guidelines

### Animation Framework Setup
```bash
# Install required dependencies
npm install framer-motion lucide-react @tailwindcss/forms
npm install --save-dev @types/node
```

### Tailwind Configuration
```javascript
// tailwind.config.js - Premium Pharmaceutical Configuration
module.exports = {
  content: ['./src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        pharma: {
          primary: '#1E3A8A',
          accent: '#10B981',
          trust: '#059669',
        },
      },
      animation: {
        'glow-pulse': 'glow-pulse 2s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'shield-check': 'shield-check 0.5s ease-out',
        'trust-glow': 'trust-glow 3s ease-in-out infinite',
      },
      keyframes: {
        'glow-pulse': {
          '0%, 100%': { 
            boxShadow: '0 0 20px rgba(16, 185, 129, 0.4)' 
          },
          '50%': { 
            boxShadow: '0 0 40px rgba(16, 185, 129, 0.8)' 
          },
        },
        'shield-check': {
          '0%': { transform: 'scale(0) rotate(-180deg)', opacity: '0' },
          '50%': { transform: 'scale(1.2) rotate(0deg)', opacity: '1' },
          '100%': { transform: 'scale(1) rotate(0deg)', opacity: '1' },
        },
        'trust-glow': {
          '0%, 100%': { 
            boxShadow: '0 0 20px rgba(30, 58, 138, 0.3)' 
          },
          '50%': { 
            boxShadow: '0 0 40px rgba(30, 58, 138, 0.6)' 
          },
        },
      },
      backdropBlur: {
        'pharma': '10px',
      },
    },
  },
  plugins: [
    require('@tailwindcss/forms'),
  ],
}
```

## Success Criteria Checklist

### Premium Visual Standards
- [ ] WOW-factor on first interaction
- [ ] Pharmaceutical trust branding consistent
- [ ] Premium gradients and glassmorphism effects
- [ ] Never plain defaults - always elevated design

### Animation Standards
- [ ] All state changes animate smoothly
- [ ] Hover effects provide glow or lift feedback
- [ ] Active states show pulse or ripple highlights
- [ ] Completion states celebrate with shield-check animations

### Trust & Compliance Standards
- [ ] DGDA compliance indicators visible
- [ ] Trust messaging integrated ("Secured by DGDA")
- [ ] Shield icons and pharmaceutical branding
- [ ] Progress indicators show trust and security

### Interaction Standards
- [ ] Interactive navigation with clear feedback
- [ ] Tooltips provide helpful details on hover
- [ ] Micro-animations on every user interaction
- [ ] Loading states maintain premium feel

---

*This design system ensures every pharmaceutical component delivers a WOW-factor user experience while maintaining DGDA compliance aesthetics and professional trust.*