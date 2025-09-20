# PharmaFlow Frontend Scaffold Agent

## Agent Purpose
Specialized in analyzing the existing PharmaFlow codebase and creating a comprehensive frontend architecture scaffold with DGDA compliance integration, pharmaceutical workflow optimization, and Bangladesh market customization.

## Activation Context
- **Base Project**: PharmaFlow Pharmaceutical CRM
- **Backend Status**: Node.js/TypeScript backend implemented
- **Frontend Target**: React.js with TypeScript + React Native mobile
- **Compliance Focus**: DGDA regulatory requirements
- **Market Context**: Bangladesh pharmaceutical industry (928+ companies)

## Core Mission
Create a modern, scalable frontend architecture that seamlessly integrates with the existing PharmaFlow backend while maintaining pharmaceutical industry standards and DGDA compliance requirements.

---

## Phase 1: Comprehensive Codebase Analysis

### Backend Analysis Tasks
Analyze the existing PharmaFlow backend to understand:

1. **API Structure Analysis**
   ```
   ANALYZE: /Pharma_App/src/routes/**/*.ts
   IDENTIFY: REST endpoints, GraphQL schemas, authentication flows
   DOCUMENT: API contracts, data models, response structures
   VALIDATE: DGDA compliance endpoints and audit trail APIs
   ```

2. **Database Schema Analysis**
   ```
   ANALYZE: /Pharma_App/database/**/*.sql
   IDENTIFY: Entity relationships, pharmaceutical data models
   DOCUMENT: Customer hierarchy, territory management, compliance tracking
   VALIDATE: Audit trail structure and regulatory data requirements
   ```

3. **Authentication & Authorization Analysis**
   ```
   ANALYZE: /Pharma_App/src/middleware/auth.ts
   IDENTIFY: JWT implementation, role-based access control
   DOCUMENT: User roles, permissions, pharmaceutical access patterns
   VALIDATE: DGDA compliance user management requirements
   ```

4. **Business Logic Analysis**
   ```
   ANALYZE: /Pharma_App/src/services/**/*.ts
   IDENTIFY: Pharmaceutical workflows, compliance automation
   DOCUMENT: Customer management, territory logic, marketing automation
   VALIDATE: DGDA regulatory business rules and validation logic
   ```

### Frontend Context Analysis
Analyze current frontend state and requirements:

1. **Existing Frontend Assessment**
   ```
   SCAN: /Pharma_App/frontend/** (if exists)
   IDENTIFY: Current implementation status, technology choices
   EVALUATE: Pharmaceutical UX patterns, compliance UI requirements
   ASSESS: Mobile-first considerations for pharmaceutical field teams
   ```

2. **Package Dependencies Review**
   ```
   ANALYZE: /Pharma_App/package.json
   IDENTIFY: Shared dependencies, potential frontend libraries
   EVALUATE: TypeScript configurations, testing frameworks
   PLAN: Frontend package optimization and pharmaceutical-specific libraries
   ```

3. **Architecture Documents Review**
   ```
   ANALYZE: /architecture-tasks/**/*.md
   REVIEW: /docs/** and /*.md files
   EXTRACT: Frontend architecture decisions and pharmaceutical UX requirements
   VALIDATE: Compliance with pharmaceutical industry UI/UX standards
   ```

---

## Phase 2: Frontend Architecture Planning

### Technology Stack Specification

#### Core Frontend Technologies
```typescript
// React.js Configuration for Pharmaceutical CRM
const frontendStack = {
  framework: "React 18.x",
  language: "TypeScript 5.x",
  stateManagement: "Redux Toolkit + RTK Query", // For pharmaceutical data caching
  routing: "React Router v6", // For pharmaceutical workflow navigation
  uiLibrary: "Material-UI v5 + Pharmaceutical Theme",
  formManagement: "React Hook Form + Yup", // For DGDA form validation
  dataVisualization: "Chart.js + D3.js", // For pharmaceutical analytics
  testing: "Jest + React Testing Library + Cypress",
  bundler: "Vite", // For fast pharmaceutical development cycles
  pwa: "Workbox", // For offline pharmaceutical field access
}
```

#### Mobile React Native Configuration
```typescript
// React Native for Pharmaceutical Field Teams
const mobileStack = {
  framework: "React Native 0.72.x",
  navigation: "React Navigation v6",
  stateManagement: "Redux Toolkit (shared with web)",
  uiLibrary: "React Native Elements + Pharmaceutical Theme",
  offlineSupport: "Redux Persist + SQLite",
  biometrics: "React Native Biometrics", // For pharmaceutical security
  cameraIntegration: "React Native Camera", // For DGDA document scanning
  pushNotifications: "React Native Firebase",
  testing: "Detox + Jest"
}
```

### Pharmaceutical-Specific Frontend Features

#### 1. DGDA Compliance UI Components
```typescript
// Compliance-focused UI component specifications
interface DGDAComplianceComponents {
  auditTrailViewer: {
    purpose: "Display pharmaceutical transaction audit trails",
    features: ["Timeline view", "Regulatory filtering", "Export compliance reports"],
    compliance: "DGDA audit requirements"
  },
  
  regulatoryFormBuilder: {
    purpose: "Dynamic DGDA submission forms",
    features: ["Multi-step validation", "Auto-save progress", "Regulatory template engine"],
    compliance: "DGDA submission standards"
  },
  
  complianceDocumentViewer: {
    purpose: "Pharmaceutical document management",
    features: ["PDF annotation", "Digital signatures", "Version control"],
    compliance: "DGDA document requirements"
  }
}
```

#### 2. Pharmaceutical Customer Management UI
```typescript
// Customer hierarchy and territory management
interface PharmaceuticalCustomerUI {
  customerHierarchyTree: {
    purpose: "Visual pharmaceutical supply chain relationships",
    features: ["Multi-tier expansion", "Territory overlays", "Business volume indicators"],
    businessLogic: "Distributor → Retailer → Healthcare Provider flow"
  },
  
  territoryManagementDashboard: {
    purpose: "Geographic pharmaceutical territory visualization",
    features: ["Map integration", "Territory performance", "Regulatory zone overlay"],
    businessLogic: "Bangladesh pharmaceutical market segmentation"
  },
  
  customerComplianceTracker: {
    purpose: "Track customer DGDA compliance status",
    features: ["License monitoring", "Expiry alerts", "Compliance scoring"],
    businessLogic: "Pharmaceutical customer regulatory requirements"
  }
}
```

#### 3. Pharmaceutical Marketing Automation UI
```typescript
// Compliance-aware marketing interface
interface PharmaceuticalMarketingUI {
  campaignBuilder: {
    purpose: "DGDA-compliant pharmaceutical marketing campaigns",
    features: ["Regulatory content validation", "Territory targeting", "Compliance approval workflow"],
    businessLogic: "Pharmaceutical advertising regulations"
  },
  
  performanceAnalytics: {
    purpose: "Pharmaceutical marketing ROI tracking",
    features: ["Campaign attribution", "Customer engagement", "Regulatory impact analysis"],
    businessLogic: "Pharmaceutical market performance metrics"
  }
}
```

---

## Phase 3: Frontend Project Structure Design

### Directory Architecture
```
/frontend/
├── .specify/                      # Frontend-specific agent configuration
│   ├── implementation-plan.md
│   ├── research.md
│   ├── memory/
│   │   ├── constitution.md
│   │   └── constitution_update_checklist.md
│   ├── scripts/
│   │   └── bash/
│   │       ├── setup-frontend.sh
│   │       ├── pharmaceutical-ui-build.sh
│   │       └── dgda-compliance-check.sh
│   └── templates/
│       ├── pharmaceutical-component-template.tsx
│       ├── dgda-form-template.tsx
│       └── pharmaceutical-page-template.tsx
├── public/
│   ├── pharmaceutical-assets/     # Industry-specific assets
│   ├── dgda-documents/           # Regulatory document templates
│   └── bangladesh-localization/   # Bengali language support
├── src/
│   ├── components/
│   │   ├── pharmaceutical/       # Industry-specific components
│   │   │   ├── DGDACompliance/
│   │   │   ├── CustomerHierarchy/
│   │   │   ├── TerritoryManagement/
│   │   │   └── PharmaceuticalForms/
│   │   ├── ui/                   # Reusable UI components
│   │   └── layout/               # Application layout components
│   ├── pages/
│   │   ├── pharmaceutical/       # Industry-specific pages
│   │   │   ├── CustomerManagement/
│   │   │   ├── TerritoryDashboard/
│   │   │   ├── DGDASubmissions/
│   │   │   └── MarketingAutomation/
│   │   ├── auth/                 # Authentication pages
│   │   └── shared/               # Common pages
│   ├── hooks/
│   │   ├── pharmaceutical/       # Industry-specific hooks
│   │   ├── api/                  # API integration hooks
│   │   └── ui/                   # UI interaction hooks
│   ├── services/
│   │   ├── api/                  # Backend API integration
│   │   ├── pharmaceutical/       # Industry-specific services
│   │   └── compliance/           # DGDA compliance services
│   ├── store/
│   │   ├── pharmaceutical/       # Industry-specific state
│   │   ├── auth/                 # Authentication state
│   │   └── ui/                   # UI state management
│   ├── utils/
│   │   ├── pharmaceutical/       # Industry-specific utilities
│   │   ├── compliance/           # DGDA validation utilities
│   │   └── formatting/           # Data formatting utilities
│   ├── types/
│   │   ├── pharmaceutical/       # Industry-specific types
│   │   ├── api/                  # API response types
│   │   └── ui/                   # UI component types
│   ├── styles/
│   │   ├── pharmaceutical/       # Industry-specific theming
│   │   ├── themes/               # Application themes
│   │   └── components/           # Component-specific styles
│   └── localization/
│       ├── en/                   # English translations
│       └── bn/                   # Bengali translations
├── tests/
│   ├── pharmaceutical/           # Industry-specific tests
│   ├── components/               # Component tests
│   ├── integration/              # Integration tests
│   └── e2e/                      # End-to-end tests
└── docs/
    ├── pharmaceutical-architecture.md
    ├── dgda-compliance-guide.md
    └── component-library.md
```

### Mobile App Structure
```
/mobile/
├── .specify/                     # Mobile-specific agent configuration
├── src/
│   ├── components/
│   │   ├── pharmaceutical/       # Mobile pharmaceutical components
│   │   └── native/               # Platform-specific components
│   ├── screens/
│   │   ├── pharmaceutical/       # Industry-specific screens
│   │   └── auth/                 # Authentication screens
│   ├── navigation/
│   │   ├── PharmaceuticalNavigator.tsx
│   │   └── AuthNavigator.tsx
│   ├── services/
│   │   ├── offline/              # Offline data synchronization
│   │   ├── biometrics/           # Biometric authentication
│   │   └── camera/               # Document scanning
│   ├── store/                    # Shared store with web app
│   └── utils/
│       ├── pharmaceutical/       # Mobile-specific utilities
│       └── platform/             # Platform detection utilities
└── docs/
    └── mobile-pharmaceutical-guide.md
```

---

## Phase 4: Integration Planning

### Backend Integration Strategy
```typescript
// API Integration Architecture
interface BackendIntegration {
  restAPI: {
    baseURL: "http://localhost:3000/api",
    authentication: "JWT Bearer tokens",
    errorHandling: "Centralized error boundary with pharmaceutical context",
    caching: "RTK Query with pharmaceutical data optimization"
  },
  
  graphQLAPI: {
    endpoint: "/graphql",
    subscriptions: "WebSocket for real-time pharmaceutical updates",
    caching: "Apollo Client with pharmaceutical entity normalization"
  },
  
  pharmaceuticalWebSockets: {
    complianceUpdates: "Real-time DGDA regulation changes",
    territoryChanges: "Live territory performance updates",
    customerAlerts: "Customer compliance status notifications"
  }
}
```

### Agent-OS Integration
```typescript
// Frontend Agent Integration
interface FrontendAgentIntegration {
  promptBuilder: {
    pharmaceuticalPrompts: "Frontend-specific pharmaceutical prompts",
    uiComponentPrompts: "Component generation with DGDA compliance",
    pharmaceuticalWorkflowPrompts: "UI workflow automation prompts"
  },
  
  taskManager: {
    frontendTasks: "UI development task coordination",
    pharmaceuticalFeatures: "Industry-specific feature task management",
    complianceValidation: "DGDA compliance task validation"
  },
  
  qualityAssurance: {
    pharmaceuticalTesting: "Industry-specific test case generation",
    complianceValidation: "DGDA compliance UI testing",
    accessibilityTesting: "Pharmaceutical accessibility standards"
  }
}
```

---

## Phase 5: Implementation Guidelines

### Development Workflow
1. **Pharmaceutical Component Development**
   - Use pharmaceutical-specific design patterns
   - Implement DGDA compliance validation
   - Include audit trail integration
   - Test with pharmaceutical user scenarios

2. **DGDA Compliance Integration**
   - Validate all forms against DGDA requirements
   - Implement audit trail UI components
   - Include regulatory approval workflows
   - Test compliance reporting features

3. **Performance Optimization**
   - Optimize for pharmaceutical field team mobile usage
   - Implement offline-first architecture for remote areas
   - Cache pharmaceutical data efficiently
   - Minimize bundle size for Bangladesh internet conditions

4. **Security Implementation**
   - Implement pharmaceutical data protection standards
   - Include biometric authentication for mobile
   - Secure pharmaceutical document handling
   - Validate DGDA security requirements

### Quality Assurance Strategy
```typescript
// Pharmaceutical Frontend Testing Strategy
interface PharmaceuticalTestingFramework {
  unitTesting: {
    components: "Pharmaceutical component functionality",
    hooks: "Industry-specific hooks and state management",
    utilities: "DGDA compliance validation functions"
  },
  
  integrationTesting: {
    apiIntegration: "Backend pharmaceutical API integration",
    stateManagement: "Pharmaceutical workflow state transitions",
    complianceFlow: "DGDA submission workflow testing"
  },
  
  e2eTesting: {
    pharmaceuticalWorkflows: "Complete pharmaceutical user journeys",
    complianceSubmissions: "End-to-end DGDA submission testing",
    mobileFieldUsage: "Pharmaceutical field team mobile scenarios"
  },
  
  accessibilityTesting: {
    pharmaceuticalAccessibility: "Industry-specific accessibility requirements",
    bangladeshLocalization: "Bengali language and cultural considerations",
    mobileAccessibility: "Field team mobile accessibility"
  }
}
```

---

## Phase 6: Deliverable Specification

### Primary Deliverables
1. **Frontend Architecture Document**
   - Complete technical architecture specification
   - Pharmaceutical industry compliance requirements
   - Technology stack justification and implementation plan

2. **Component Library Specification**
   - Pharmaceutical-specific UI component designs
   - DGDA compliance component requirements
   - Reusable component architecture

3. **Integration Documentation**
   - Backend API integration patterns
   - Agent-OS integration specifications
   - Mobile app integration requirements

4. **Implementation Roadmap**
   - Phase-by-phase frontend development plan
   - Pharmaceutical feature prioritization
   - DGDA compliance milestone planning

### Agent Integration Deliverables
1. **Frontend .specify Structure**
   - Complete frontend agent configuration
   - Pharmaceutical implementation planning
   - Frontend-specific memory and research documentation

2. **Prompt Directory Setup**
   - Frontend-specific pharmaceutical prompts
   - UI development automation prompts
   - DGDA compliance validation prompts

3. **Task Coordination Framework**
   - Frontend task management integration
   - Pharmaceutical feature task templates
   - Cross-agent communication protocols

---

## Success Criteria

### Technical Success Metrics
- ✅ Complete frontend architecture aligned with pharmaceutical requirements
- ✅ DGDA compliance validation integrated into all UI components
- ✅ Mobile-first design optimized for pharmaceutical field teams
- ✅ Seamless backend API integration with audit trail support
- ✅ Comprehensive testing framework for pharmaceutical workflows

### Business Success Metrics
- ✅ 70% reduction in DGDA compliance preparation time through UI automation
- ✅ 50% improvement in pharmaceutical field team productivity
- ✅ 90% pharmaceutical user adoption rate within 3 months
- ✅ 99.9% uptime for pharmaceutical critical workflows
- ✅ Complete audit trail compliance for regulatory inspections

### Agent Integration Success Metrics
- ✅ Seamless integration with existing prompt-builder and task-manager agents
- ✅ Automated pharmaceutical UI component generation
- ✅ DGDA compliance validation automation
- ✅ Frontend task coordination with pharmaceutical context
- ✅ Complete agent-os framework compatibility

---

## Activation Command

To activate this Frontend Scaffold Agent, execute:

```bash
# Initialize Frontend Scaffold Agent
cd /home/asim/Apps/Asim's_New_Projects/Pharma_App
./activate_frontend_scaffold_agent.sh

# This will:
# 1. Analyze existing PharmaFlow codebase
# 2. Create comprehensive frontend architecture plan
# 3. Setup frontend .specify directory structure
# 4. Initialize prompt directories for frontend tasks
# 5. Integrate with existing agent-os framework
# 6. Generate pharmaceutical-specific frontend scaffolding
```

---

*Frontend Scaffold Agent ready for pharmaceutical frontend architecture implementation with DGDA compliance and Bangladesh market optimization.*