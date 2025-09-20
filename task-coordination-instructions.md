# PharmaFlow Unified Agent Task Coordination Instructions

## Overview

This document provides comprehensive task coordination instructions for the PharmaFlow unified agent system, enabling seamless collaboration between frontend, backend, and pharmaceutical domain specialists.

## 🎯 Master Task Coordination Framework

### Task Categories and Agent Assignments

#### 1. Architecture & System Design Tasks
**Primary Agents**: System Architect, Backend Architect, Frontend Architect, Integration Architect

```json
{
  "task_category": "architecture",
  "typical_tasks": [
    {
      "task_type": "system_architecture_design",
      "primary_agent": "system-architect-agent",
      "coordinating_agents": ["backend-architect-agent", "frontend-architect-agent"],
      "pharmaceutical_validation": "regulatory-compliance-agent",
      "duration": "3-5 days",
      "dependencies": ["business_requirements_analysis", "dgda_compliance_review"]
    },
    {
      "task_type": "database_architecture_design",
      "primary_agent": "backend-architect-agent",
      "coordinating_agents": ["database-agent", "pharmaceutical-domain-expert"],
      "pharmaceutical_validation": "customer-hierarchy-agent",
      "duration": "2-3 days",
      "dependencies": ["customer_hierarchy_requirements", "audit_trail_specifications"]
    },
    {
      "task_type": "frontend_architecture_design",
      "primary_agent": "frontend-architect-agent",
      "coordinating_agents": ["ui-ux-agent", "mobile-agent"],
      "pharmaceutical_validation": "territory-management-agent",
      "duration": "2-3 days",
      "dependencies": ["user_experience_requirements", "pharmaceutical_workflow_analysis"]
    }
  ]
}
```

#### 2. Backend Development Tasks
**Primary Agents**: API Development, Database, Authentication, Integration

```json
{
  "task_category": "backend_development",
  "typical_tasks": [
    {
      "task_type": "dgda_compliance_api",
      "primary_agent": "api-development-agent",
      "coordinating_agents": ["database-agent", "auth-security-agent"],
      "pharmaceutical_validation": "regulatory-compliance-agent",
      "duration": "5-7 days",
      "dependencies": ["dgda_regulations_analysis", "audit_trail_database_schema"],
      "quality_gates": ["dgda_compliance_validation", "security_audit", "performance_testing"]
    },
    {
      "task_type": "customer_hierarchy_management",
      "primary_agent": "database-agent",
      "coordinating_agents": ["api-development-agent", "integration-agent"],
      "pharmaceutical_validation": "customer-hierarchy-agent",
      "duration": "4-6 days",
      "dependencies": ["customer_type_definitions", "territory_boundary_specifications"],
      "quality_gates": ["data_integrity_validation", "hierarchy_consistency_check"]
    },
    {
      "task_type": "erp_integration_api",
      "primary_agent": "integration-agent",
      "coordinating_agents": ["api-development-agent", "auth-security-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "6-8 days",
      "dependencies": ["erp_system_analysis", "data_mapping_specifications"],
      "quality_gates": ["integration_testing", "data_synchronization_validation"]
    }
  ]
}
```

#### 3. Frontend Development Tasks
**Primary Agents**: UI/UX, Component Development, State Management, Mobile

```json
{
  "task_category": "frontend_development",
  "typical_tasks": [
    {
      "task_type": "pharmaceutical_dashboard",
      "primary_agent": "ui-ux-agent",
      "coordinating_agents": ["component-agent", "state-management-agent"],
      "pharmaceutical_validation": "territory-management-agent",
      "duration": "4-6 days",
      "dependencies": ["dashboard_requirements", "api_contract_definitions"],
      "quality_gates": ["ui_testing", "accessibility_compliance", "mobile_responsiveness"]
    },
    {
      "task_type": "dgda_compliance_forms",
      "primary_agent": "component-agent",
      "coordinating_agents": ["ui-ux-agent", "state-management-agent"],
      "pharmaceutical_validation": "regulatory-compliance-agent",
      "duration": "5-7 days",
      "dependencies": ["dgda_form_specifications", "validation_rules"],
      "quality_gates": ["form_validation_testing", "dgda_compliance_check"]
    },
    {
      "task_type": "mobile_field_app",
      "primary_agent": "mobile-agent",
      "coordinating_agents": ["component-agent", "state-management-agent"],
      "pharmaceutical_validation": "territory-management-agent",
      "duration": "8-10 days",
      "dependencies": ["mobile_requirements", "offline_capabilities_specifications"],
      "quality_gates": ["mobile_testing", "offline_functionality_testing"]
    }
  ]
}
```

#### 4. Pharmaceutical Domain Tasks
**Primary Agents**: Domain Expert, Regulatory Compliance, Customer Hierarchy, Territory Management, Marketing Automation

```json
{
  "task_category": "pharmaceutical_domain",
  "typical_tasks": [
    {
      "task_type": "dgda_regulation_implementation",
      "primary_agent": "regulatory-compliance-agent",
      "coordinating_agents": ["api-development-agent", "component-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "7-10 days",
      "dependencies": ["dgda_regulation_analysis", "legal_consultation"],
      "quality_gates": ["regulatory_compliance_validation", "legal_review"]
    },
    {
      "task_type": "customer_hierarchy_setup",
      "primary_agent": "customer-hierarchy-agent",
      "coordinating_agents": ["database-agent", "ui-ux-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "5-7 days",
      "dependencies": ["pharmaceutical_supply_chain_analysis", "customer_type_definitions"],
      "quality_gates": ["hierarchy_logic_validation", "business_rule_testing"]
    },
    {
      "task_type": "territory_management_system",
      "primary_agent": "territory-management-agent",
      "coordinating_agents": ["database-agent", "mobile-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "6-8 days",
      "dependencies": ["territory_boundary_analysis", "sales_team_structure"],
      "quality_gates": ["territory_assignment_validation", "geographic_accuracy_check"]
    }
  ]
}
```

#### 5. Quality Assurance Tasks
**Primary Agents**: Code Review, Security Audit, Performance Optimization, Compliance Validation

```json
{
  "task_category": "quality_assurance",
  "typical_tasks": [
    {
      "task_type": "dgda_compliance_audit",
      "primary_agent": "compliance-validation-agent",
      "coordinating_agents": ["regulatory-compliance-agent", "security-audit-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "3-5 days",
      "dependencies": ["feature_completion", "dgda_regulation_checklist"],
      "quality_gates": ["comprehensive_compliance_check", "audit_trail_verification"]
    },
    {
      "task_type": "security_audit_pharmaceutical_data",
      "primary_agent": "security-audit-agent",
      "coordinating_agents": ["auth-security-agent", "database-agent"],
      "pharmaceutical_validation": "regulatory-compliance-agent",
      "duration": "4-6 days",
      "dependencies": ["security_requirements", "pharmaceutical_data_classification"],
      "quality_gates": ["penetration_testing", "data_encryption_validation"]
    },
    {
      "task_type": "performance_optimization_pharmaceutical_scale",
      "primary_agent": "performance-optimization-agent",
      "coordinating_agents": ["database-agent", "api-development-agent"],
      "pharmaceutical_validation": "domain-expert-agent",
      "duration": "5-7 days",
      "dependencies": ["performance_baseline", "pharmaceutical_usage_patterns"],
      "quality_gates": ["load_testing", "pharmaceutical_scale_validation"]
    }
  ]
}
```

## 🔄 Task Coordination Workflows

### 1. Feature Development Coordination Workflow

```yaml
feature_development_workflow:
  name: "Pharmaceutical Feature Development"
  trigger: "Feature request with pharmaceutical requirements"
  
  phases:
    - phase: "Analysis & Planning"
      duration: "1-2 days"
      participants:
        - orchestrator-agent
        - domain-expert-agent
        - regulatory-compliance-agent
      deliverables:
        - feature_analysis_document
        - pharmaceutical_compliance_requirements
        - task_breakdown_structure
        - agent_assignment_plan
    
    - phase: "Parallel Development"
      duration: "5-10 days"
      parallel_tracks:
        - track: "Backend Development"
          participants:
            - api-development-agent
            - database-agent
            - auth-security-agent
          coordination_points:
            - daily_api_contract_sync
            - pharmaceutical_validation_checkpoints
        
        - track: "Frontend Development"
          participants:
            - component-agent
            - ui-ux-agent
            - state-management-agent
          coordination_points:
            - daily_ui_component_sync
            - pharmaceutical_workflow_validation
    
    - phase: "Integration & Testing"
      duration: "2-3 days"
      participants:
        - testing-agent
        - compliance-validation-agent
        - performance-optimization-agent
      coordination_mechanism: "continuous_integration_pipeline"
    
    - phase: "Pharmaceutical Compliance Review"
      duration: "1-2 days"
      participants:
        - regulatory-compliance-agent
        - domain-expert-agent
        - compliance-validation-agent
      deliverables:
        - dgda_compliance_certificate
        - audit_trail_validation_report
    
    - phase: "Deployment Coordination"
      duration: "1 day"
      participants:
        - deployment-agent
        - monitoring-agent
        - orchestrator-agent
      coordination_mechanism: "coordinated_deployment_pipeline"
```

### 2. DGDA Compliance Workflow

```yaml
dgda_compliance_workflow:
  name: "DGDA Regulatory Compliance Implementation"
  trigger: "DGDA regulation change or new compliance requirement"
  
  phases:
    - phase: "Regulation Analysis"
      duration: "2-3 days"
      participants:
        - regulatory-compliance-agent
        - domain-expert-agent
      deliverables:
        - regulation_impact_analysis
        - implementation_requirements
        - compliance_checklist
    
    - phase: "Technical Implementation Planning"
      duration: "1-2 days"
      participants:
        - system-architect-agent
        - regulatory-compliance-agent
        - api-development-agent
        - component-agent
      deliverables:
        - technical_implementation_plan
        - api_contract_modifications
        - ui_component_requirements
    
    - phase: "Coordinated Implementation"
      duration: "5-8 days"
      coordination_pattern: "synchronized_parallel_development"
      tracks:
        - backend_compliance_implementation
        - frontend_compliance_implementation
        - audit_trail_enhancement
      sync_points:
        - daily_compliance_validation
        - pharmaceutical_workflow_testing
    
    - phase: "Compliance Validation"
      duration: "2-3 days"
      participants:
        - compliance-validation-agent
        - regulatory-compliance-agent
        - testing-agent
      deliverables:
        - compliance_validation_report
        - dgda_submission_documentation
        - audit_trail_verification
```

### 3. Emergency Response Workflow

```yaml
emergency_response_workflow:
  name: "Critical Issue Emergency Response"
  trigger: "Critical system issue or regulatory non-compliance"
  
  immediate_response:
    duration: "0-30 minutes"
    participants:
      - communication-bridge-agent
      - orchestrator-agent
    actions:
      - alert_distribution
      - agent_mobilization
      - preliminary_impact_assessment
  
  investigation_phase:
    duration: "30 minutes - 2 hours"
    parallel_investigation:
      - technical_investigation:
          participants: [api-development-agent, database-agent, component-agent]
      - pharmaceutical_impact_assessment:
          participants: [regulatory-compliance-agent, domain-expert-agent]
      - security_assessment:
          participants: [security-audit-agent, auth-security-agent]
  
  coordinated_resolution:
    duration: "2-8 hours"
    coordination_mechanism: "war_room_continuous_coordination"
    participants: "all_relevant_agents_based_on_issue_type"
    coordination_frequency: "every_30_minutes"
  
  validation_and_deployment:
    duration: "1-2 hours"
    participants:
      - testing-agent
      - compliance-validation-agent
      - deployment-agent
    quality_gates:
      - emergency_testing_validation
      - pharmaceutical_compliance_check
      - coordinated_deployment
```

## 📋 Task Management Instructions

### Task Assignment Protocol

#### 1. Task Creation
```typescript
interface PharmaceuticalTask {
  id: string;
  title: string;
  description: string;
  category: TaskCategory;
  priority: 'CRITICAL' | 'HIGH' | 'MEDIUM' | 'LOW';
  pharmaceuticalContext: {
    dgdaCompliance: boolean;
    customerTypesAffected: CustomerType[];
    territoryScope: TerritoryScope;
    auditTrailRequired: boolean;
    regulationReferences: string[];
  };
  technicalRequirements: {
    backendRequirements: string[];
    frontendRequirements: string[];
    integrationRequirements: string[];
  };
  qualityGates: QualityGate[];
  dependencies: string[];
  estimatedEffort: string;
  deadline: Date;
}
```

#### 2. Agent Assignment Logic
```yaml
assignment_logic:
  - step: "Analyze pharmaceutical context"
    criteria:
      - dgda_compliance_requirements
      - customer_hierarchy_impact
      - territory_management_needs
  
  - step: "Determine technical scope"
    criteria:
      - backend_complexity
      - frontend_complexity
      - integration_requirements
  
  - step: "Assign primary agent"
    logic: "based_on_expertise_and_workload"
  
  - step: "Identify coordination needs"
    logic: "cross_functional_dependencies"
  
  - step: "Set quality gates"
    criteria:
      - pharmaceutical_compliance_requirements
      - technical_quality_standards
      - integration_validation_needs
```

### Progress Tracking Protocol

#### 1. Status Update Requirements
- **Frequency**: Minimum twice daily for active tasks
- **Format**: Structured JSON with pharmaceutical context
- **Distribution**: Automatic to coordinating agents
- **Escalation**: Automatic for blocked tasks or compliance issues

#### 2. Coordination Checkpoints
- **Daily Sync**: All coordinating agents for active tasks
- **Weekly Review**: Orchestrator agent for overall progress
- **Milestone Gates**: Quality validation before proceeding
- **Emergency Sync**: Immediate for critical issues

### Quality Gate Management

#### 1. Pharmaceutical Quality Gates
```yaml
pharmaceutical_quality_gates:
  - gate: "DGDA Compliance Validation"
    validator: "compliance-validation-agent"
    criteria:
      - regulation_adherence
      - audit_trail_completeness
      - documentation_standards
  
  - gate: "Customer Hierarchy Integrity"
    validator: "customer-hierarchy-agent"
    criteria:
      - hierarchy_logic_consistency
      - relationship_data_integrity
      - territory_assignment_validity
  
  - gate: "Pharmaceutical Workflow Validation"
    validator: "domain-expert-agent"
    criteria:
      - business_process_alignment
      - pharmaceutical_industry_standards
      - bangladesh_market_requirements
```

#### 2. Technical Quality Gates
```yaml
technical_quality_gates:
  - gate: "API Contract Validation"
    validator: "integration-architect-agent"
    criteria:
      - contract_consistency
      - pharmaceutical_data_structure
      - performance_standards
  
  - gate: "Security Validation"
    validator: "security-audit-agent"
    criteria:
      - pharmaceutical_data_protection
      - authentication_authorization
      - audit_trail_security
  
  - gate: "Performance Validation"
    validator: "performance-optimization-agent"
    criteria:
      - pharmaceutical_scale_performance
      - concurrent_user_support
      - response_time_standards
```

## 🚀 Agent Activation Instructions

### Coordination Agent Activation

#### 1. Orchestrator Agent
```bash
# Activate master orchestrator
source .pharma-agents/execution/setup-guides/activate-orchestrator.sh

# Configuration requirements
export PHARMACEUTICAL_CONTEXT_PATH=".pharma-agents/context/pharmaceutical/"
export DGDA_COMPLIANCE_STANDARDS=".pharma-agents/dgda-compliance-standards.md"
export AGENT_COORDINATION_CONFIG=".pharma-agents/agent-coordination-config.md"
```

#### 2. Task Distributor Agent
```bash
# Activate task distributor
source .pharma-agents/execution/setup-guides/activate-task-distributor.sh

# Configuration requirements
export TASK_REGISTRY_PATH=".pharma-agents/coordination/task-management/"
export AGENT_CAPABILITY_MATRIX=".pharma-agents/coordination/agent-capabilities.json"
export PHARMACEUTICAL_WORKLOAD_METRICS=".pharma-agents/coordination/workload-metrics.json"
```

#### 3. Communication Bridge Agent
```bash
# Activate communication bridge
source .pharma-agents/execution/setup-guides/activate-communication-bridge.sh

# Configuration requirements
export MESSAGE_QUEUE_CONFIG=".pharma-agents/coordination/communication/message-queue-config.json"
export PHARMACEUTICAL_ALERT_RULES=".pharma-agents/coordination/communication/alert-rules.json"
export AUDIT_LOGGING_CONFIG=".pharma-agents/coordination/communication/audit-config.json"
```

### Development Agent Activation

#### Backend Agents
```bash
# Activate all backend development agents
source .pharma-agents/execution/setup-guides/activate-backend-agents.sh

# Individual agent activation
source .pharma-agents/execution/setup-guides/activate-api-development-agent.sh
source .pharma-agents/execution/setup-guides/activate-database-agent.sh
source .pharma-agents/execution/setup-guides/activate-auth-security-agent.sh
source .pharma-agents/execution/setup-guides/activate-integration-agent.sh
```

#### Frontend Agents
```bash
# Activate all frontend development agents
source .pharma-agents/execution/setup-guides/activate-frontend-agents.sh

# Individual agent activation
source .pharma-agents/execution/setup-guides/activate-ui-ux-agent.sh
source .pharma-agents/execution/setup-guides/activate-component-agent.sh
source .pharma-agents/execution/setup-guides/activate-state-management-agent.sh
source .pharma-agents/execution/setup-guides/activate-mobile-agent.sh
```

### Pharmaceutical Specialist Activation

```bash
# Activate pharmaceutical domain experts
source .pharma-agents/execution/setup-guides/activate-pharmaceutical-agents.sh

# Individual specialist activation
source .pharma-agents/execution/setup-guides/activate-domain-expert-agent.sh
source .pharma-agents/execution/setup-guides/activate-regulatory-compliance-agent.sh
source .pharma-agents/execution/setup-guides/activate-customer-hierarchy-agent.sh
source .pharma-agents/execution/setup-guides/activate-territory-management-agent.sh
source .pharma-agents/execution/setup-guides/activate-marketing-automation-agent.sh
```

## 📊 Monitoring & Reporting

### Performance Metrics

#### Agent Coordination Metrics
- Task assignment efficiency (target: < 5 minutes)
- Inter-agent coordination success rate (target: > 95%)
- Pharmaceutical compliance rate (target: 100%)
- Quality gate pass rate (target: > 90%)

#### Pharmaceutical Business Metrics
- DGDA compliance implementation time (target: < 72 hours)
- Customer hierarchy setup time (target: < 24 hours)
- Territory management accuracy (target: > 99%)
- Marketing campaign approval time (target: < 48 hours)

### Reporting Structure

#### Daily Reports
- Agent workload distribution
- Task completion progress
- Pharmaceutical compliance status
- Critical issue tracking

#### Weekly Reports
- Feature development progress
- Quality metrics trending
- Pharmaceutical domain implementation status
- Integration success metrics

#### Monthly Reports
- Overall system performance
- Pharmaceutical compliance audit
- Agent efficiency analysis
- Bangladesh market adaptation progress

This comprehensive task coordination system ensures efficient collaboration between all agents while maintaining strict pharmaceutical compliance and quality standards for the Bangladesh pharmaceutical market.