# Migration Execution Script - Phase 3
# PharmaFlow Agent Coordination System - Context & Configuration Migration

echo "📁 Starting PharmaFlow Migration Phase 3: Context & Configuration Migration"
echo "Lead Agent: system-architect-agent.md"
echo "Supporting Agents: orchestrator-agent.md, task-distributor-agent.md"
echo ""

# Task P3.1: Migrate Technical Context
echo "⚙️ Task P3.1: Migrating Technical Context"
echo "Assigned Agent: system-architect-agent.md"

# Complete backend context migration
echo "Migrating backend technical context..."
echo "Source: Pharma_App/.specify/ → Target: .pharma-agents/context/technical/backend/"

# Copy backend implementation plan
if [ -f "Pharma_App/.specify/implementation-plan.md" ]; then
    cp "Pharma_App/.specify/implementation-plan.md" .pharma-agents/context/technical/backend/
    echo "✅ Backend implementation plan migrated"
else
    echo "ℹ️ Backend implementation plan not found"
fi

# Copy backend research
if [ -f "Pharma_App/.specify/research.md" ]; then
    cp "Pharma_App/.specify/research.md" .pharma-agents/context/technical/backend/
    echo "✅ Backend research migrated"
else
    echo "ℹ️ Backend research not found"
fi

# Copy backend memory directory
if [ -d "Pharma_App/.specify/memory" ]; then
    cp -r "Pharma_App/.specify/memory" .pharma-agents/context/technical/backend/
    echo "✅ Backend memory context migrated"
else
    echo "ℹ️ Backend memory directory not found"
fi

# Copy backend scripts
if [ -d "Pharma_App/.specify/scripts" ]; then
    cp -r "Pharma_App/.specify/scripts" .pharma-agents/context/technical/backend/
    echo "✅ Backend automation scripts migrated"
else
    echo "ℹ️ Backend scripts directory not found"
fi

# Copy backend templates
if [ -d "Pharma_App/.specify/templates" ]; then
    cp -r "Pharma_App/.specify/templates" .pharma-agents/context/technical/backend/
    echo "✅ Backend templates migrated"
else
    echo "ℹ️ Backend templates directory not found"
fi

# Frontend context migration
echo "Migrating frontend technical context..."
echo "Source: frontend/.specify/ → Target: .pharma-agents/context/technical/frontend/"

# Copy frontend implementation plan
if [ -f "frontend/.specify/implementation-plan.md" ]; then
    cp "frontend/.specify/implementation-plan.md" .pharma-agents/context/technical/frontend/
    echo "✅ Frontend implementation plan migrated"
else
    echo "ℹ️ Frontend implementation plan not found"
fi

# Copy frontend research
if [ -f "frontend/.specify/research.md" ]; then
    cp "frontend/.specify/research.md" .pharma-agents/context/technical/frontend/
    echo "✅ Frontend research migrated"
else
    echo "ℹ️ Frontend research not found"
fi

# Copy frontend backend analysis
if [ -f "frontend/.specify/backend-analysis.md" ]; then
    cp "frontend/.specify/backend-analysis.md" .pharma-agents/context/technical/frontend/
    echo "✅ Frontend backend analysis migrated"
else
    echo "ℹ️ Frontend backend analysis not found"
fi

# Copy frontend memory directory
if [ -d "frontend/.specify/memory" ]; then
    cp -r "frontend/.specify/memory" .pharma-agents/context/technical/frontend/
    echo "✅ Frontend memory context migrated"
else
    echo "ℹ️ Frontend memory directory not found"
fi

# Copy frontend scripts
if [ -d "frontend/.specify/scripts" ]; then
    cp -r "frontend/.specify/scripts" .pharma-agents/context/technical/frontend/
    echo "✅ Frontend automation scripts migrated"
else
    echo "ℹ️ Frontend scripts directory not found"
fi

echo "✅ Task P3.1 Completed: Technical context migration complete"
echo ""

# Task P3.2: Migrate Pharmaceutical Business Context
echo "💊 Task P3.2: Migrating Pharmaceutical Business Context"
echo "Assigned Agent: orchestrator-agent.md (DGDA Compliance Expert)"

# Migrate DGDA compliance context
echo "Migrating DGDA compliance context..."
echo "Source: .agent-os/compliance/ → Target: .pharma-agents/context/pharmaceutical/"

if [ -d ".agent-os/compliance" ]; then
    # Copy compliance configuration files
    if ls .agent-os/compliance/*.json 1> /dev/null 2>&1; then
        cp .agent-os/compliance/*.json .pharma-agents/context/pharmaceutical/
        echo "✅ DGDA compliance configuration migrated"
    fi
    
    # Copy compliance reports
    if [ -d ".agent-os/compliance/reports" ]; then
        cp -r .agent-os/compliance/reports .pharma-agents/context/pharmaceutical/
        echo "✅ DGDA compliance reports migrated"
    fi
    
    # Copy compliance documentation
    if ls .agent-os/compliance/*.md 1> /dev/null 2>&1; then
        cp .agent-os/compliance/*.md .pharma-agents/context/pharmaceutical/
        echo "✅ DGDA compliance documentation migrated"
    fi
    
    # Copy any other compliance files
    find .agent-os/compliance -type f -not -path "*/reports/*" -not -name "*.json" -not -name "*.md" | while read file; do
        cp "$file" .pharma-agents/context/pharmaceutical/
    done
    echo "✅ Additional compliance files migrated"
else
    echo "ℹ️ No .agent-os/compliance directory found"
fi

# Create pharmaceutical business context documentation
echo "Creating pharmaceutical business context documentation..."
cat > .pharma-agents/context/pharmaceutical/bangladesh-pharma-market.md << 'EOF'
# Bangladesh Pharmaceutical Market Context

## Market Overview
- **Total Companies**: 928+ pharmaceutical companies in Bangladesh
- **Regulatory Authority**: DGDA (Directorate General of Drug Administration)
- **Market Structure**: Highly regulated pharmaceutical industry with strict compliance requirements

## Customer Hierarchy
- **Distributors**: Primary pharmaceutical distributors serving regional markets
- **Retailers**: Pharmacy chains and independent pharmacies
- **Healthcare Providers**: Hospitals, clinics, and medical institutions

## DGDA Regulatory Framework
- **Licensing Requirements**: All pharmaceutical companies must maintain DGDA licenses
- **Submission Processes**: Regular regulatory submissions and compliance reporting
- **Audit Requirements**: Complete audit trails for all pharmaceutical operations
- **Quality Standards**: Adherence to Good Manufacturing Practices (GMP)

## Business Processes
- **Territory Management**: Geographic and regulatory zone-based operations
- **ERP Integration**: SAP, Oracle, Microsoft Dynamics integration requirements
- **Communication Channels**: Email, SMS, WhatsApp with compliance logging
- **Data Protection**: Pharmaceutical data security and privacy requirements

## Compliance Requirements
- **Documentation**: Complete pharmaceutical business process documentation
- **Audit Trails**: All operations must maintain detailed audit logs
- **Regulatory Reporting**: Regular compliance reports to DGDA
- **Quality Assurance**: Continuous monitoring and validation processes
EOF

echo "✅ Bangladesh pharmaceutical market context created"

echo "✅ Task P3.2 Completed: Pharmaceutical business context migration complete"
echo ""

# Task P3.3: Migrate Communication Protocols
echo "📡 Task P3.3: Migrating Communication Protocols"
echo "Assigned Agent: task-distributor-agent.md"

# Migrate agent communication protocols
echo "Migrating agent communication protocols..."
echo "Source: .agent-os/communication/ → Target: .pharma-agents/coordination/communication/"

if [ -d ".agent-os/communication" ]; then
    # Copy communication protocols
    cp -r .agent-os/communication/* .pharma-agents/coordination/communication/
    echo "✅ Agent communication protocols migrated"
    
    # Count migrated communication files
    COMM_FILES=$(find .pharma-agents/coordination/communication -type f | wc -l)
    echo "📊 Migrated $COMM_FILES communication protocol files"
else
    echo "ℹ️ No .agent-os/communication directory found"
fi

# Create enhanced pharmaceutical communication protocols
echo "Creating enhanced pharmaceutical communication protocols..."
cat > .pharma-agents/coordination/communication/pharmaceutical-coordination-protocol.md << 'EOF'
# Pharmaceutical Agent Coordination Protocol

## Agent Communication Standards
- **Message Format**: Structured pharmaceutical context messages
- **DGDA Compliance**: All communications include regulatory context
- **Audit Logging**: Complete communication audit trails
- **Error Handling**: Pharmaceutical-specific error recovery procedures

## Frontend-Backend Coordination
- **API Integration**: Real-time pharmaceutical data synchronization
- **State Management**: Pharmaceutical business state coordination
- **Error Recovery**: Graceful degradation for critical pharmaceutical processes
- **Performance Monitoring**: Response time tracking for pharmaceutical operations

## Pharmaceutical Workflow Communication
- **DGDA Submissions**: Regulatory workflow coordination messages
- **Customer Management**: Multi-tier customer hierarchy coordination
- **ERP Integration**: External system communication protocols
- **Compliance Validation**: Real-time compliance checking communication

## Task Coordination
- **Task Assignment**: Pharmaceutical domain-aware task distribution
- **Progress Tracking**: Real-time pharmaceutical project monitoring
- **Quality Gates**: Compliance validation checkpoints
- **Escalation Procedures**: Pharmaceutical-specific escalation protocols
EOF

echo "✅ Enhanced pharmaceutical communication protocols created"

echo "✅ Task P3.3 Completed: Communication protocols migration complete"
echo ""

# Migration Summary and Validation
echo "📊 Phase 3 Migration Summary:"
echo "==============================="

# Count migrated context files
BACKEND_CONTEXT=$(find .pharma-agents/context/technical/backend -type f 2>/dev/null | wc -l)
FRONTEND_CONTEXT=$(find .pharma-agents/context/technical/frontend -type f 2>/dev/null | wc -l)
PHARMA_CONTEXT=$(find .pharma-agents/context/pharmaceutical -type f 2>/dev/null | wc -l)
COMM_PROTOCOLS=$(find .pharma-agents/coordination/communication -type f 2>/dev/null | wc -l)

echo "🔧 Backend Context Files: $BACKEND_CONTEXT"
echo "🎨 Frontend Context Files: $FRONTEND_CONTEXT"
echo "💊 Pharmaceutical Context Files: $PHARMA_CONTEXT"
echo "📡 Communication Protocol Files: $COMM_PROTOCOLS"

TOTAL_CONTEXT=$((BACKEND_CONTEXT + FRONTEND_CONTEXT + PHARMA_CONTEXT + COMM_PROTOCOLS))
echo "📈 Total Context Files Migrated: $TOTAL_CONTEXT"

echo ""
echo "🎉 PHASE 3 COMPLETED SUCCESSFULLY!"
echo "✅ Technical context fully migrated (frontend & backend)"
echo "✅ Pharmaceutical business context integrated with DGDA compliance"
echo "✅ Communication protocols enhanced for pharmaceutical coordination"
echo "✅ Bangladesh pharmaceutical market context established"
echo ""
echo "Next Phase: Phase 4 - Prompts & Templates Migration (Day 5)"
echo "Lead Agent: orchestrator-agent.md (Prompt Specialist)"
echo "Tasks: Migrate and categorize pharmaceutical prompts and templates"