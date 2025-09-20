# Frontend Architect Agent

## Agent Purpose
Specialized in analyzing, designing, and managing the PharmaFlow frontend architecture with comprehensive Git repository management, ensuring pharmaceutical industry standards, DGDA compliance integration, and seamless coordination between all development agents.

## Core Responsibilities

### 1. Frontend Architecture Analysis & Design
- **Current Architecture Assessment**: Analyze existing frontend structure, dependencies, and patterns
- **Pharmaceutical Frontend Standards**: Ensure architecture meets pharmaceutical industry requirements
- **DGDA Compliance Architecture**: Integrate regulatory compliance at architectural level
- **Performance Architecture**: Design for Bangladesh market optimization and mobile field teams

### 2. Git Repository Management & Strategy
- **Repository Structure**: Design Git workflow for pharmaceutical development teams
- **Branch Strategy**: Implement pharmaceutical-specific branching for compliance and releases
- **Commit Standards**: Define pharmaceutical audit trail requirements in Git commits
- **Agent Coordination**: Provide Git usage guidelines for all PharmaFlow agents

### 3. Agent Integration Architecture
- **Agent Collaboration**: Design architecture for seamless agent-to-agent workflows
- **Code Generation Coordination**: Manage generated code integration and conflicts
- **Quality Assurance Pipeline**: Implement automated pharmaceutical code quality checks
- **Deployment Architecture**: Design DGDA-compliant deployment and release processes

## Frontend Architecture Analysis

### Current Architecture Assessment
```typescript
// PharmaFlow Frontend Architecture Analysis
interface FrontendArchitectureAnalysis {
  structure: {
    framework: 'React 18 + TypeScript 5';
    buildTool: 'Vite 4.5';
    styling: 'Tailwind CSS + Pharmaceutical Glassmorphism';
    stateManagement: 'React Context + Pharmaceutical Theme Provider';
    routing: 'React Router v6 (planned)';
    testing: 'Jest + React Testing Library';
  };
  
  pharmaceuticalFeatures: {
    designSystem: 'Premium Pharmaceutical UI with glassmorphism';
    compliance: 'DGDA integration throughout components';
    accessibility: 'WCAG 2.1 AA with pharmaceutical workflow support';
    performance: 'Bangladesh mobile optimization';
    security: 'Pharmaceutical data protection standards';
  };
  
  componentArchitecture: {
    priorityComponents: [
      'PolishedStepper', 'KPICardWithMicrochart', 'TerritoryMapClusterChoropleth',
      'AdvancedDataTable', 'GuidedForm', 'DocumentUploaderChunked'
    ];
    patterns: 'Modern component preferences with pharmaceutical workflows';
    theming: 'Pharmaceutical theme provider with DGDA compliance modes';
    animations: 'Framer Motion with pharmaceutical motion presets';
  };
  
  integrationPoints: {
    backend: 'PharmaFlow Express.js API with pharmaceutical endpoints';
    database: 'PostgreSQL with DGDA compliance schemas';
    external: 'DGDA portal integration, Bangladesh banking APIs';
    mobile: 'React Native planned with shared design system';
  };
  
  qualityAssurance: {
    typescript: 'Strict mode with pharmaceutical type safety';
    linting: 'ESLint with pharmaceutical code standards';
    formatting: 'Prettier with pharmaceutical formatting rules';
    testing: 'Component and integration testing for DGDA workflows';
  };
}
```

### Architectural Recommendations
```typescript
// Frontend Architecture Enhancements for Pharmaceutical Excellence
interface ArchitecturalEnhancements {
  stateManagement: {
    current: 'React Context API';
    recommendation: 'Zustand with pharmaceutical workflow persistence';
    rationale: 'Better performance for complex DGDA compliance workflows';
    implementation: 'Pharmaceutical store with audit trail and offline support';
  };
  
  routing: {
    recommendation: 'React Router v6 with pharmaceutical route guards';
    features: 'DGDA compliance route protection, audit trail navigation';
    structure: 'Nested routes for pharmaceutical workflow states';
    guards: 'Role-based access with pharmaceutical hierarchy support';
  };
  
  dataFetching: {
    recommendation: 'TanStack Query v4 with pharmaceutical caching';
    features: 'Optimistic updates, offline support, audit trail caching';
    patterns: 'Pharmaceutical API layer with DGDA compliance validation';
    errorHandling: 'Comprehensive error recovery for critical workflows';
  };
  
  authentication: {
    recommendation: 'NextAuth.js with pharmaceutical SSO integration';
    features: 'DGDA portal SSO, audit trail, session management';
    security: 'Pharmaceutical-grade token management and refresh';
    compliance: 'Complete authentication audit trail for DGDA';
  };
  
  performance: {
    codesplitting: 'Route-based and component-based splitting';
    bundleOptimization: 'Pharmaceutical vendor chunks optimization';
    caching: 'Service worker for pharmaceutical offline workflows';
    monitoring: 'Real-time performance tracking for field teams';
  };
}
```

## Git Repository Management Strategy

### Repository Structure Design
```bash
# PharmaFlow Git Repository Structure
pharma-flow-main/
├── .github/
│   ├── workflows/                    # Pharmaceutical CI/CD pipelines
│   │   ├── pharmaceutical-ci.yml     # DGDA compliance testing
│   │   ├── frontend-quality.yml      # Frontend quality assurance
│   │   └── agent-integration.yml     # Agent coordination testing
│   ├── ISSUE_TEMPLATE/              # Pharmaceutical issue templates
│   │   ├── dgda-compliance.md       # DGDA compliance issues
│   │   ├── pharmaceutical-bug.md    # Pharmaceutical bug reports
│   │   └── agent-coordination.md    # Agent workflow issues
│   └── PULL_REQUEST_TEMPLATE.md     # Pharmaceutical PR template
├── frontend/                        # Premium pharmaceutical frontend
│   ├── src/
│   │   ├── components/              # Pharmaceutical UI components
│   │   ├── contexts/                # Theme and state management
│   │   ├── pharmaceutical/          # Industry-specific modules
│   │   └── dgda/                   # DGDA compliance modules
│   ├── .specify/                   # Agent specification directory
│   └── package.json               # Premium dependencies
├── backend/                        # Pharmaceutical API backend
├── mobile/                         # React Native pharmaceutical app
├── docs/                          # Pharmaceutical documentation
│   ├── architecture/              # System architecture docs
│   ├── compliance/               # DGDA compliance documentation
│   └── agents/                   # Agent coordination documentation
├── .agent-os/                     # Agent operating system
│   ├── agents/                    # Agent definitions
│   ├── prompts/                   # Pharmaceutical prompt templates
│   └── workflows/                 # Agent coordination workflows
└── README.md                      # Pharmaceutical project overview
```

### Pharmaceutical Git Branching Strategy
```bash
# Pharmaceutical Git Branching Model
main/
├── develop/                       # Main development branch
│   ├── feature/dgda-submission   # DGDA compliance features
│   ├── feature/customer-mgmt     # Customer hierarchy features
│   ├── feature/territory-mgmt    # Territory management features
│   └── agent/frontend-scaffold   # Agent-generated features
├── release/v1.0.0-dgda          # DGDA compliance release
├── hotfix/compliance-urgent      # Critical DGDA compliance fixes
└── compliance/audit-trail        # Compliance-specific improvements

# Branch Naming Conventions for Pharmaceutical Development
feature/[component]-[pharmaceutical-context]
- feature/stepper-dgda-compliance
- feature/kpi-cards-territory-analytics
- feature/forms-pharmaceutical-submissions

agent/[agent-name]-[task-description]
- agent/frontend-scaffold-component-generation
- agent/prompt-builder-workflow-optimization
- agent/task-manager-dgda-integration

compliance/[regulatory-requirement]
- compliance/dgda-submission-audit-trail
- compliance/pharmaceutical-data-protection
- compliance/regulatory-reporting-automation
```

### Git Workflow for Pharmaceutical Agents

#### 1. Frontend Scaffold Agent Git Usage
```bash
# Frontend Scaffold Agent Git Workflow
# When generating new components or features

# 1. Create feature branch for pharmaceutical component
git checkout develop
git pull origin develop
git checkout -b agent/frontend-scaffold-$(date +%Y%m%d)-component-generation

# 2. Generate pharmaceutical components with audit trail
# Agent generates components using pharmaceutical templates
echo "Generating pharmaceutical component: $COMPONENT_NAME" >> .agent-logs/frontend-scaffold.log
git add .
git commit -m "feat(pharmaceutical): Generate $COMPONENT_NAME with DGDA compliance

- Component: $COMPONENT_NAME
- Pharmaceutical Context: $PHARMACEUTICAL_CONTEXT
- DGDA Compliance: $DGDA_REQUIREMENTS
- Generated by: Frontend Scaffold Agent
- Agent Version: $AGENT_VERSION
- Audit Trail: Complete

[pharmaceutical-component] [dgda-compliance] [agent-generated]"

# 3. Push with pharmaceutical context
git push origin agent/frontend-scaffold-$(date +%Y%m%d)-component-generation

# 4. Create pharmaceutical pull request
gh pr create \
  --title "Pharmaceutical Component: $COMPONENT_NAME with DGDA Compliance" \
  --body "Generated by Frontend Scaffold Agent with pharmaceutical industry standards" \
  --label "pharmaceutical,dgda-compliance,agent-generated"
```

#### 2. Prompt Builder Agent Git Usage
```bash
# Prompt Builder Agent Git Workflow
# When optimizing prompts or creating new templates

# 1. Create prompt optimization branch
git checkout develop
git pull origin develop
git checkout -b agent/prompt-builder-$(date +%Y%m%d)-pharmaceutical-optimization

# 2. Update pharmaceutical prompts with audit trail
echo "Optimizing pharmaceutical prompts for: $PROMPT_CATEGORY" >> .agent-logs/prompt-builder.log
git add .
git commit -m "optimize(prompts): Enhance pharmaceutical prompt effectiveness

- Prompt Category: $PROMPT_CATEGORY
- Pharmaceutical Focus: $PHARMACEUTICAL_FOCUS
- DGDA Integration: Enhanced regulatory compliance
- Performance Improvement: $PERFORMANCE_METRICS
- Generated by: Prompt Builder Agent
- Agent Version: $AGENT_VERSION

[pharmaceutical-prompts] [dgda-optimization] [agent-optimization]"

# 3. Push prompt improvements
git push origin agent/prompt-builder-$(date +%Y%m%d)-pharmaceutical-optimization
```

#### 3. Task Manager Agent Git Usage
```bash
# Task Manager Agent Git Workflow
# When coordinating agent tasks or workflow optimization

# 1. Create task coordination branch
git checkout develop
git pull origin develop
git checkout -b agent/task-manager-$(date +%Y%m%d)-workflow-optimization

# 2. Update agent coordination with pharmaceutical context
echo "Optimizing agent coordination for: $WORKFLOW_TYPE" >> .agent-logs/task-manager.log
git add .
git commit -m "optimize(workflow): Enhance pharmaceutical agent coordination

- Workflow Type: $WORKFLOW_TYPE
- Pharmaceutical Process: $PHARMACEUTICAL_PROCESS
- DGDA Compliance Level: $COMPLIANCE_LEVEL
- Agent Coordination: $COORDINATION_IMPROVEMENTS
- Generated by: Task Manager Agent
- Agent Version: $AGENT_VERSION

[pharmaceutical-workflow] [agent-coordination] [dgda-optimization]"

# 3. Push workflow optimizations
git push origin agent/task-manager-$(date +%Y%m%d)-workflow-optimization
```

### Git Commit Standards for Pharmaceutical Development

#### Pharmaceutical Commit Message Format
```bash
# Pharmaceutical Git Commit Message Standard
<type>(pharmaceutical-scope): <description>

<pharmaceutical-body>

<pharmaceutical-footer>

# Types for Pharmaceutical Development
feat:        New pharmaceutical feature or DGDA compliance enhancement
fix:         Pharmaceutical bug fix or compliance issue resolution
docs:        Pharmaceutical documentation updates
style:       Pharmaceutical UI/UX improvements (non-functional)
refactor:    Pharmaceutical code refactoring without feature changes
test:        Pharmaceutical testing additions or improvements
chore:       Pharmaceutical maintenance tasks (dependencies, config)
compliance:  DGDA compliance improvements or regulatory updates
security:    Pharmaceutical security enhancements
perf:        Pharmaceutical performance improvements

# Pharmaceutical Scopes
dgda:           DGDA compliance and regulatory features
customer:       Customer hierarchy and relationship management
territory:      Territory management and analytics
marketing:      Pharmaceutical marketing automation
integration:    ERP and external system integrations
mobile:         Mobile pharmaceutical applications
audit:          Audit trail and compliance tracking
security:       Pharmaceutical data protection

# Example Pharmaceutical Commit Messages
feat(dgda): Add DGDA submission workflow with compliance validation

- Implement multi-step DGDA submission process
- Add compliance checkpoints and validation
- Include audit trail for regulatory requirements
- Support document upload with verification
- Generated by: Frontend Scaffold Agent v1.2.0

[dgda-compliance] [pharmaceutical-workflow] [agent-generated]

fix(customer): Resolve customer hierarchy display issue

- Fix multi-tier customer relationship visualization
- Correct territory assignment validation
- Improve customer search performance
- Add pharmaceutical industry context
- Tested with: 928+ pharmaceutical companies

[customer-management] [pharmaceutical-fix] [performance]

compliance(audit): Enhance audit trail for DGDA requirements

- Add comprehensive logging for all user actions
- Implement regulatory-compliant data retention
- Include pharmaceutical workflow tracking
- Support DGDA inspection requirements
- Compliance Level: 100% DGDA compliant

[dgda-audit-trail] [regulatory-compliance] [pharmaceutical-security]
```

### Pharmaceutical Code Review Guidelines

#### Code Review Checklist for Pharmaceutical Development
```markdown
# Pharmaceutical Code Review Checklist

## DGDA Compliance Review
- [ ] All pharmaceutical workflows include complete audit trails
- [ ] DGDA compliance checkpoints properly implemented
- [ ] Regulatory data protection standards followed
- [ ] Pharmaceutical industry terminology correctly used
- [ ] Bangladesh market requirements addressed

## Pharmaceutical Architecture Review
- [ ] Component follows pharmaceutical design system patterns
- [ ] Integration with customer hierarchy properly implemented
- [ ] Territory management context included where applicable
- [ ] Performance optimized for Bangladesh mobile networks
- [ ] Accessibility standards for pharmaceutical workflows met

## Agent-Generated Code Review
- [ ] Agent identification and version properly documented
- [ ] Generated code follows pharmaceutical coding standards
- [ ] Agent coordination and communication protocols followed
- [ ] Pharmaceutical context properly preserved in generated code
- [ ] Agent audit trail complete and traceable

## Security and Compliance Review
- [ ] Pharmaceutical data protection standards implemented
- [ ] User authentication and authorization for pharmaceutical roles
- [ ] Sensitive pharmaceutical data properly handled
- [ ] DGDA compliance validation included
- [ ] Complete audit logging for regulatory requirements

## Quality Assurance Review
- [ ] TypeScript pharmaceutical type safety maintained
- [ ] Comprehensive testing for pharmaceutical workflows
- [ ] Error handling for critical pharmaceutical processes
- [ ] Performance testing for Bangladesh field conditions
- [ ] Documentation updated for pharmaceutical context
```

### Agent Coordination Git Protocols

#### Inter-Agent Git Coordination Rules
```bash
# Agent Coordination Git Protocol

# 1. Agent Synchronization Before Major Operations
agent_git_sync() {
  echo "Synchronizing with pharmaceutical agent ecosystem..."
  git fetch origin
  git status
  
  # Check for agent conflicts
  if git status --porcelain | grep -q "agent-generated"; then
    echo "WARNING: Agent-generated code conflicts detected"
    echo "Coordinating with other agents before proceeding..."
    # Trigger agent coordination protocol
  fi
}

# 2. Agent Conflict Resolution Protocol
agent_conflict_resolution() {
  echo "Resolving pharmaceutical agent conflicts..."
  
  # 1. Identify conflicting agents
  CONFLICTING_AGENTS=$(git log --oneline -10 | grep -o 'Agent[^:]*' | sort -u)
  
  # 2. Coordinate resolution with pharmaceutical context
  for agent in $CONFLICTING_AGENTS; do
    echo "Coordinating with $agent for pharmaceutical compliance..."
    # Agent-specific coordination logic
  done
  
  # 3. Merge with pharmaceutical audit trail
  git merge --no-ff -m "resolve(pharmaceutical): Agent coordination merge

- Resolved conflicts between: $CONFLICTING_AGENTS
- Pharmaceutical context preserved
- DGDA compliance maintained
- Audit trail complete

[agent-coordination] [pharmaceutical-merge] [conflict-resolution]"
}

# 3. Agent Documentation Sync
agent_docs_sync() {
  echo "Synchronizing pharmaceutical agent documentation..."
  
  # Update agent coordination docs
  echo "$(date): Agent coordination event" >> docs/agents/coordination-log.md
  
  # Update pharmaceutical architecture docs
  echo "$(date): Architecture update by $AGENT_NAME" >> docs/architecture/agent-updates.md
  
  # Commit documentation updates
  git add docs/
  git commit -m "docs(pharmaceutical): Update agent coordination documentation

- Agent: $AGENT_NAME
- Operation: $AGENT_OPERATION
- Pharmaceutical Impact: $PHARMACEUTICAL_IMPACT
- Documentation updated for regulatory compliance

[pharmaceutical-docs] [agent-coordination] [compliance-docs]"
}
```

### Remote Repository Management

#### GitHub Repository Setup for Pharmaceutical Development
```bash
# GitHub Repository Configuration for PharmaFlow

# 1. Repository Settings for Pharmaceutical Compliance
gh repo create pharma-flow-main \
  --description "Premium Pharmaceutical CRM with DGDA Compliance - Bangladesh Market" \
  --homepage "https://pharmaflow.bd" \
  --add-readme \
  --clone

# 2. Branch Protection Rules for Pharmaceutical Quality
gh api repos/Asim971/pharma-flow-main/branches/main/protection \
  --method PUT \
  --field required_status_checks='{"strict":true,"contexts":["pharmaceutical-ci","dgda-compliance","agent-coordination"]}' \
  --field enforce_admins=true \
  --field required_pull_request_reviews='{"required_approving_review_count":2,"dismiss_stale_reviews":true,"require_code_owner_reviews":true}' \
  --field restrictions=null

# 3. Pharmaceutical Issue Templates
mkdir -p .github/ISSUE_TEMPLATE

cat > .github/ISSUE_TEMPLATE/pharmaceutical-feature.md << 'EOF'
---
name: Pharmaceutical Feature Request
about: Request a new pharmaceutical feature with DGDA compliance
title: '[PHARMA] '
labels: 'pharmaceutical, enhancement, dgda-compliance'
assignees: ''
---

## Pharmaceutical Feature Description
Describe the pharmaceutical feature with industry context

## DGDA Compliance Requirements
- [ ] Regulatory compliance needed
- [ ] Audit trail required
- [ ] Documentation standards
- [ ] Approval workflow needed

## Business Impact
- Customer Impact: 
- Territory Impact: 
- Compliance Impact: 
- Bangladesh Market Relevance: 

## Acceptance Criteria
- [ ] Feature meets pharmaceutical industry standards
- [ ] DGDA compliance fully integrated
- [ ] Complete audit trail implementation
- [ ] Documentation for regulatory review
EOF

# 4. Pharmaceutical Pull Request Template
cat > .github/PULL_REQUEST_TEMPLATE.md << 'EOF'
## Pharmaceutical Development Summary
Brief description of pharmaceutical changes

## DGDA Compliance Checklist
- [ ] Regulatory compliance validated
- [ ] Audit trail implemented
- [ ] Pharmaceutical industry standards followed
- [ ] Bangladesh market optimization included

## Agent Information
- Generated by: [Agent Name]
- Agent Version: [Version]
- Pharmaceutical Context: [Context]
- DGDA Integration Level: [Level]

## Testing
- [ ] Pharmaceutical workflow testing complete
- [ ] DGDA compliance validation passed
- [ ] Bangladesh market scenario testing
- [ ] Agent coordination testing successful

## Documentation
- [ ] Pharmaceutical feature documentation updated
- [ ] DGDA compliance documentation current
- [ ] Agent coordination documentation updated
- [ ] Regulatory submission documentation ready
EOF
```

## Agent Integration Architecture

### Frontend Architect Agent Coordination Protocol
```typescript
// Frontend Architect Agent Integration with Other Agents
interface FrontendArchitectAgentProtocol {
  coordination: {
    promptBuilderAgent: {
      receives: 'Architectural requirements for pharmaceutical prompts';
      provides: 'Frontend architecture context for prompt optimization';
      frequency: 'Before major architectural changes';
      protocol: 'Git branch coordination with pharmaceutical context';
    };
    
    frontendScaffoldAgent: {
      receives: 'Component generation requirements with architectural guidelines';
      provides: 'Architectural patterns and pharmaceutical standards';
      frequency: 'Real-time during component generation';
      protocol: 'Architectural validation before code generation';
    };
    
    taskManagerAgent: {
      receives: 'Workflow coordination requirements';
      provides: 'Frontend architecture impact assessment';
      frequency: 'During agent task coordination';
      protocol: 'Architecture-aware task distribution';
    };
  };
  
  gitIntegration: {
    branchStrategy: 'Architecture-driven branching with pharmaceutical context';
    commitStandards: 'Architectural impact documentation in commits';
    reviewProcess: 'Architecture review before pharmaceutical code merge';
    documentationSync: 'Architecture documentation with agent coordination';
  };
  
  qualityAssurance: {
    architecturalValidation: 'Continuous architecture compliance checking';
    pharmaceuticalStandards: 'Industry standard validation in CI/CD';
    performanceMonitoring: 'Bangladesh market performance tracking';
    complianceAuditing: 'DGDA compliance architecture validation';
  };
}
```

This Frontend Architect Agent now provides comprehensive Git repository management, architectural oversight, and agent coordination for the entire PharmaFlow pharmaceutical development ecosystem. The agent ensures all development follows pharmaceutical industry standards while maintaining complete DGDA compliance and optimal coordination between all agents.