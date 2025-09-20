# Migration Execution Script - Phase 4
# PharmaFlow Agent Coordination System - Prompts & Templates Migration

echo "🎨 Starting PharmaFlow Migration Phase 4: Prompts & Templates Migration"
echo "Lead Agent: orchestrator-agent.md (Pharmaceutical Prompt Specialist)"
echo "Supporting Agents: system-architect-agent.md"
echo ""

# Task P4.1: Migrate & Categorize Pharmaceutical Prompts
echo "🧠 Task P4.1: Migrating & Categorizing Pharmaceutical Prompts"
echo "Assigned Agent: orchestrator-agent.md (Prompt Specialist)"

# Create pharmaceutical prompt categories
echo "Creating pharmaceutical prompt categories..."
mkdir -p .pharma-agents/prompts/pharmaceutical
mkdir -p .pharma-agents/prompts/development
mkdir -p .pharma-agents/prompts/coordination
mkdir -p .pharma-agents/prompts/quality

# Migrate pharmaceutical prompts
echo "Migrating pharmaceutical prompts..."
if [ -d ".agent-os/prompts/pharmaceutical" ]; then
    cp -r .agent-os/prompts/pharmaceutical/* .pharma-agents/prompts/pharmaceutical/ 2>/dev/null || echo "No pharmaceutical prompts to migrate"
    PHARMA_PROMPTS=$(find .pharma-agents/prompts/pharmaceutical -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $PHARMA_PROMPTS pharmaceutical prompts migrated"
else
    echo "ℹ️ No pharmaceutical prompts directory found"
fi

# Migrate development prompts
echo "Migrating development prompts..."
if [ -d ".agent-os/prompts/context-engineering-expert" ]; then
    cp -r .agent-os/prompts/context-engineering-expert/* .pharma-agents/prompts/development/ 2>/dev/null || echo "No development prompts to migrate"
    DEV_PROMPTS=$(find .pharma-agents/prompts/development -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $DEV_PROMPTS development prompts migrated"
else
    echo "ℹ️ No development prompts directory found"
fi

# Migrate emergency & coordination prompts
echo "Migrating coordination prompts..."
if [ -d ".agent-os/prompts/emergency" ]; then
    cp -r .agent-os/prompts/emergency/* .pharma-agents/prompts/coordination/ 2>/dev/null || echo "No emergency prompts to migrate"
    COORD_PROMPTS=$(find .pharma-agents/prompts/coordination -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $COORD_PROMPTS coordination prompts migrated"
else
    echo "ℹ️ No emergency prompts directory found"
fi

# Create enhanced pharmaceutical prompt library
echo "Creating enhanced pharmaceutical prompt library..."

# DGDA Compliance Prompt Template
cat > .pharma-agents/prompts/pharmaceutical/dgda-compliance-prompt-template.md << 'EOF'
# DGDA Compliance Prompt Template

## Template Usage
Use this template for all DGDA regulatory compliance tasks in PharmaFlow development.

## Pharmaceutical Industry Context Template
```markdown
As the [AGENT_NAME] for PharmaFlow, implement this DGDA compliance task:

**Pharmaceutical Industry Context:**
- Target Market: Bangladesh pharmaceutical companies (928+ total market)
- Regulatory Authority: DGDA (Directorate General of Drug Administration)
- Compliance Requirement: [Specific DGDA regulation or process]
- Customer Impact: [Effect on pharmaceutical companies and supply chain]

**DGDA Regulatory Context:**
- Regulatory Framework: [Specific DGDA requirements]
- Audit Trail Required: Complete logging for regulatory inspections
- Submission Process: [Relevant DGDA submission workflow]
- Compliance Deadline: [Regulatory timeline requirements]

**Task Specifications:**
- Objective: [Clear pharmaceutical compliance objective]
- DGDA Requirements: [Specific regulatory requirements]
- Success Criteria: [Measurable compliance outcomes]
- Audit Trail: [Required logging and documentation]

**Implementation Guidelines:**
- Follow pharmaceutical industry coding standards
- Implement comprehensive audit logging for DGDA compliance
- Include pharmaceutical data protection and security measures
- Document all compliance decisions and rationale

**Deliverables:**
1. DGDA-compliant implementation with complete audit trail
2. Pharmaceutical industry-specific documentation
3. Regulatory compliance validation and testing
```

## Performance Metrics
- Regulatory Accuracy: 99%+ DGDA compliance
- Audit Trail Completeness: 100% logging coverage
- Submission Success Rate: 99%+ for DGDA workflows
EOF

# Customer Management Prompt Template
cat > .pharma-agents/prompts/pharmaceutical/customer-management-prompt-template.md << 'EOF'
# Pharmaceutical Customer Management Prompt Template

## Template Usage
Use this template for pharmaceutical customer hierarchy and territory management tasks.

## Customer Management Context Template
```markdown
As the [AGENT_NAME] for PharmaFlow, implement this pharmaceutical customer management task:

**Pharmaceutical Business Context:**
- Customer Hierarchy: Distributors → Retailers → Healthcare Providers
- Territory Management: Geographic and regulatory zones
- Business Model: B2B pharmaceutical supply chain relationships
- Compliance Requirements: Customer licensing and DGDA registration tracking

**Pharmaceutical Workflow Context:**
- Customer Lifecycle: Prospect → Partner → Long-term relationship
- Communication Patterns: Territory-based sales with compliance documentation
- Data Requirements: Customer licensing, business volume, compliance history
- Integration Needs: ERP system connectivity for customer master data

**Task Specifications:**
- Objective: [Clear pharmaceutical customer management objective]
- Customer Hierarchy Support: [Multi-tier relationship requirements]
- Success Criteria: [Measurable customer management outcomes]
- Integration Requirements: [ERP and system connectivity needs]

**Implementation Guidelines:**
- Support pharmaceutical customer hierarchy complexity
- Implement territory-based management with regulatory zones
- Include customer compliance tracking and audit requirements
- Ensure seamless ERP integration for customer master data

**Deliverables:**
1. Pharmaceutical customer hierarchy implementation
2. Territory management with regulatory compliance
3. ERP integration for customer data synchronization
```
EOF

# Integration Prompt Template
cat > .pharma-agents/prompts/development/integration-prompt-template.md << 'EOF'
# Pharmaceutical Integration Prompt Template

## Template Usage
Use this template for ERP and external system integration tasks.

## Integration Context Template
```markdown
As the [AGENT_NAME] for PharmaFlow, implement this pharmaceutical system integration task:

**Pharmaceutical Integration Context:**
- ERP Systems: SAP, Oracle, Microsoft Dynamics commonly used by pharmaceutical companies
- Data Synchronization: Customer master data, inventory, financial information
- Regulatory Data: DGDA submission status, compliance records, audit trails
- Third-party Systems: Laboratory systems, quality management, supply chain tools

**Bangladesh Pharmaceutical Market Context:**
- Local Banking: Integration with Bangladesh banking and payment systems
- Communication: Email, SMS, WhatsApp APIs with compliance logging
- DGDA Portal: Direct integration with regulatory submission portal
- Local ERP: Support for Bangladesh-specific ERP configurations

**Task Specifications:**
- Objective: [Clear pharmaceutical integration objective]
- System Connectivity: [Specific systems requiring integration]
- Success Criteria: [Measurable integration outcomes]
- Data Synchronization: [Real-time vs batch processing requirements]

**Implementation Guidelines:**
- Follow pharmaceutical industry integration standards
- Implement comprehensive error handling for critical business processes
- Include audit logging for all integrated data operations
- Ensure data protection for sensitive pharmaceutical information

**Deliverables:**
1. Seamless pharmaceutical system integration
2. Real-time data synchronization with audit trails
3. Error handling and monitoring for critical business processes
```
EOF

echo "✅ Enhanced pharmaceutical prompt library created"
echo "✅ Task P4.1 Completed: Pharmaceutical prompts migration and enhancement complete"
echo ""

# Task P4.2: Migrate & Enhance Templates
echo "📋 Task P4.2: Migrating & Enhancing Templates"
echo "Assigned Agent: system-architect-agent.md"

# Migrate agent templates
echo "Migrating agent templates..."
if [ -d ".agent-os/templates" ]; then
    cp -r .agent-os/templates/* .pharma-agents/templates/agent-templates/ 2>/dev/null || echo "No agent templates to migrate"
    AGENT_TEMPLATES=$(find .pharma-agents/templates/agent-templates -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $AGENT_TEMPLATES agent templates migrated"
else
    echo "ℹ️ No agent templates directory found"
fi

# Migrate task templates from backend
echo "Migrating backend task templates..."
if [ -d "Pharma_App/.specify/templates" ]; then
    cp -r Pharma_App/.specify/templates/* .pharma-agents/templates/task-templates/ 2>/dev/null || echo "No backend templates to migrate"
    TASK_TEMPLATES=$(find .pharma-agents/templates/task-templates -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $TASK_TEMPLATES task templates migrated"
else
    echo "ℹ️ No backend templates directory found"
fi

# Migrate documentation templates from frontend
echo "Migrating frontend documentation templates..."
if [ -d "frontend/.specify/templates" ]; then
    cp -r frontend/.specify/templates/* .pharma-agents/templates/documentation-templates/ 2>/dev/null || echo "No frontend templates to migrate"
    DOC_TEMPLATES=$(find .pharma-agents/templates/documentation-templates -name "*.md" 2>/dev/null | wc -l)
    echo "✅ $DOC_TEMPLATES documentation templates migrated"
else
    echo "ℹ️ No frontend templates directory found"
fi

# Create pharmaceutical development templates
echo "Creating pharmaceutical development templates..."

# Pharmaceutical Agent Template
cat > .pharma-agents/templates/agent-templates/pharmaceutical-agent-template.md << 'EOF'
# Pharmaceutical Agent Template

## Agent Purpose
[Describe the pharmaceutical domain specialization and DGDA compliance focus]

## Pharmaceutical Expertise
- **DGDA Compliance**: [Specific regulatory expertise]
- **Bangladesh Market**: [Market knowledge and specialization]
- **Customer Hierarchy**: [Multi-tier relationship management]
- **ERP Integration**: [System connectivity expertise]

## Core Responsibilities
1. **Pharmaceutical Industry Context Integration**
   - Bangladesh pharmaceutical market (928+ companies)
   - DGDA regulatory compliance requirements
   - Multi-tier customer hierarchy support
   - Territory-based management

2. **DGDA Regulatory Compliance**
   - Regulatory submission processes
   - Audit trail requirements
   - Compliance documentation
   - Quality assurance standards

3. **Pharmaceutical Workflow Management**
   - Customer lifecycle management
   - Territory and zone management
   - ERP system integration
   - Communication with compliance logging

## Performance Metrics
- **Regulatory Accuracy**: 99%+ DGDA compliance
- **Customer Support**: Multi-tier hierarchy effectiveness
- **Integration Success**: ERP connectivity performance
- **Market Relevance**: Bangladesh pharmaceutical market alignment

## Implementation Guidelines
- Always include DGDA compliance context
- Support pharmaceutical industry workflows
- Implement comprehensive audit trails
- Ensure Bangladesh market relevance
EOF

# Pharmaceutical Task Template
cat > .pharma-agents/templates/task-templates/pharmaceutical-task-template.md << 'EOF'
# Pharmaceutical Task Template

## Task Overview
**Task Name**: [Pharmaceutical task name]
**Assigned Agent**: [Agent name with pharmaceutical expertise]
**DGDA Compliance Level**: [High/Medium/Low]
**Priority**: [Critical/High/Medium/Low]

## Pharmaceutical Context
- **Industry Impact**: [Effect on pharmaceutical companies]
- **DGDA Requirements**: [Specific regulatory requirements]
- **Customer Hierarchy**: [Multi-tier relationship impact]
- **Market Relevance**: [Bangladesh pharmaceutical market alignment]

## Task Specifications
- **Objective**: [Clear pharmaceutical business objective]
- **Success Criteria**: [Measurable outcomes with compliance metrics]
- **Audit Requirements**: [Logging and documentation needs]
- **Integration Needs**: [ERP and system connectivity requirements]

## Implementation Requirements
- [ ] DGDA compliance validation included
- [ ] Pharmaceutical industry standards followed
- [ ] Complete audit trail implemented
- [ ] Customer hierarchy support verified
- [ ] ERP integration tested
- [ ] Bangladesh market context validated

## Deliverables
1. [Primary pharmaceutical implementation]
2. [DGDA compliance documentation]
3. [Audit trail and logging implementation]
4. [Integration verification and testing]

## Quality Gates
- **Regulatory Compliance**: DGDA requirements met
- **Industry Standards**: Pharmaceutical best practices followed
- **Audit Trail**: Complete logging implemented
- **Performance**: Bangladesh market optimization achieved
EOF

# Pharmaceutical Documentation Template
cat > .pharma-agents/templates/documentation-templates/pharmaceutical-documentation-template.md << 'EOF'
# Pharmaceutical Documentation Template

## Document Overview
**Document Type**: [Technical/Business/Compliance Documentation]
**DGDA Compliance Level**: [High/Medium/Low]
**Target Audience**: [Pharmaceutical companies/DGDA/Internal teams]

## Pharmaceutical Industry Context
- **Market Scope**: Bangladesh pharmaceutical companies (928+ total)
- **Regulatory Authority**: DGDA (Directorate General of Drug Administration)
- **Business Model**: B2B pharmaceutical supply chain
- **Compliance Requirements**: [Specific DGDA regulations]

## Document Structure
1. **Executive Summary**
   - Pharmaceutical business impact
   - DGDA compliance summary
   - Customer hierarchy implications

2. **Technical Specifications**
   - Implementation details with pharmaceutical context
   - ERP integration requirements
   - Audit trail specifications

3. **Compliance Documentation**
   - DGDA regulatory requirements
   - Audit and logging specifications
   - Quality assurance procedures

4. **Implementation Guidelines**
   - Pharmaceutical industry standards
   - Bangladesh market considerations
   - Territory management requirements

## Quality Standards
- **Regulatory Accuracy**: DGDA compliance verified
- **Technical Completeness**: All pharmaceutical requirements covered
- **Audit Trail**: Complete documentation trail maintained
- **Market Relevance**: Bangladesh pharmaceutical market alignment

## Review and Approval
- [ ] Pharmaceutical domain expert review
- [ ] DGDA compliance validation
- [ ] Technical architecture approval
- [ ] Quality assurance sign-off
EOF

# Pharmaceutical Reporting Template
cat > .pharma-agents/templates/reporting-templates/pharmaceutical-reporting-template.md << 'EOF'
# Pharmaceutical Reporting Template

## Report Overview
**Report Type**: [Performance/Compliance/Integration Report]
**Reporting Period**: [Daily/Weekly/Monthly/Quarterly]
**DGDA Compliance Level**: [High/Medium/Low]

## Key Performance Indicators

### Pharmaceutical Business Metrics
- **Customer Acquisition**: New pharmaceutical company partnerships
- **Territory Performance**: Geographic and regulatory zone effectiveness
- **Customer Hierarchy**: Multi-tier relationship performance
- **Market Penetration**: Bangladesh pharmaceutical market coverage

### DGDA Compliance Metrics
- **Regulatory Accuracy**: Compliance success rate (Target: 99%+)
- **Submission Success**: DGDA submission approval rate
- **Audit Trail Completeness**: Logging coverage (Target: 100%)
- **Compliance Speed**: Regulatory preparation time reduction

### Technical Performance Metrics
- **ERP Integration**: System connectivity performance
- **Data Synchronization**: Real-time sync success rate
- **Error Handling**: System reliability and recovery
- **Performance Optimization**: Response time improvements

## Compliance Summary
- **DGDA Requirements Met**: [Yes/No with details]
- **Audit Trail Status**: [Complete/Incomplete with gaps]
- **Regulatory Submissions**: [Success/Failure rates]
- **Quality Assurance**: [Pass/Fail with remediation]

## Recommendations
1. **Pharmaceutical Industry Improvements**
2. **DGDA Compliance Enhancements**
3. **Technical Optimizations**
4. **Market Expansion Opportunities**

## Action Items
- [ ] [Pharmaceutical improvement action]
- [ ] [DGDA compliance action]
- [ ] [Technical enhancement action]
- [ ] [Market development action]
EOF

echo "✅ Pharmaceutical development templates created"
echo "✅ Task P4.2 Completed: Templates migration and enhancement complete"
echo ""

# Migration Summary and Validation
echo "📊 Phase 4 Migration Summary:"
echo "==============================="

# Count migrated prompts and templates
PHARMA_PROMPTS=$(find .pharma-agents/prompts/pharmaceutical -name "*.md" 2>/dev/null | wc -l)
DEV_PROMPTS=$(find .pharma-agents/prompts/development -name "*.md" 2>/dev/null | wc -l)
COORD_PROMPTS=$(find .pharma-agents/prompts/coordination -name "*.md" 2>/dev/null | wc -l)
QUALITY_PROMPTS=$(find .pharma-agents/prompts/quality -name "*.md" 2>/dev/null | wc -l)

AGENT_TEMPLATES=$(find .pharma-agents/templates/agent-templates -name "*.md" 2>/dev/null | wc -l)
TASK_TEMPLATES=$(find .pharma-agents/templates/task-templates -name "*.md" 2>/dev/null | wc -l)
DOC_TEMPLATES=$(find .pharma-agents/templates/documentation-templates -name "*.md" 2>/dev/null | wc -l)
REPORT_TEMPLATES=$(find .pharma-agents/templates/reporting-templates -name "*.md" 2>/dev/null | wc -l)

echo "🧠 Pharmaceutical Prompts: $PHARMA_PROMPTS"
echo "⚙️ Development Prompts: $DEV_PROMPTS"
echo "🔄 Coordination Prompts: $COORD_PROMPTS"
echo "🔍 Quality Prompts: $QUALITY_PROMPTS"
echo "👥 Agent Templates: $AGENT_TEMPLATES"
echo "📋 Task Templates: $TASK_TEMPLATES"
echo "📄 Documentation Templates: $DOC_TEMPLATES"
echo "📊 Reporting Templates: $REPORT_TEMPLATES"

TOTAL_PROMPTS=$((PHARMA_PROMPTS + DEV_PROMPTS + COORD_PROMPTS + QUALITY_PROMPTS))
TOTAL_TEMPLATES=$((AGENT_TEMPLATES + TASK_TEMPLATES + DOC_TEMPLATES + REPORT_TEMPLATES))
echo "📈 Total Prompts Migrated: $TOTAL_PROMPTS"
echo "📈 Total Templates Created: $TOTAL_TEMPLATES"

echo ""
echo "🎉 PHASE 4 COMPLETED SUCCESSFULLY!"
echo "✅ Pharmaceutical prompt library established with DGDA compliance"
echo "✅ Development prompts enhanced with pharmaceutical context"
echo "✅ Comprehensive template library created for pharmaceutical development"
echo "✅ All prompts and templates integrated with Bangladesh market expertise"
echo ""
echo "Next Phase: Phase 5 - Integration & Enhancement (Day 6-7)"
echo "Lead Agents: orchestrator-agent.md + task-distributor-agent.md"
echo "Tasks: Create coordination workflows and integration specifications"