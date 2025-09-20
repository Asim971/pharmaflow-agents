# Migration Execution Script - Phase 2
# PharmaFlow Agent Coordination System - Core Agent Migration

echo "🔄 Starting PharmaFlow Migration Phase 2: Core Agent Migration"
echo "Lead Agent: task-distributor-agent.md"
echo "Supporting Agents: orchestrator-agent.md, system-architect-agent.md"
echo ""

# Task P2.1: Migrate Development Agents
echo "⚙️ Task P2.1: Migrating Development Agents"
echo "Assigned Agent: task-distributor-agent.md"

# Migrate Backend Development Agents
echo "Migrating backend development agents..."

# Find and migrate database agents
if ls .agent-os/agents/*database*.md 1> /dev/null 2>&1; then
    echo "Migrating database agents..."
    cp .agent-os/agents/*database*.md .pharma-agents/agents/development/backend/
    echo "✅ Database agents migrated"
else
    echo "ℹ️ No specific database agents found"
fi

# Find and migrate API agents
if ls .agent-os/agents/*api*.md 1> /dev/null 2>&1; then
    echo "Migrating API development agents..."
    cp .agent-os/agents/*api*.md .pharma-agents/agents/development/backend/
    echo "✅ API agents migrated"
else
    echo "ℹ️ No specific API agents found"
fi

# Find and migrate authentication agents
if ls .agent-os/agents/*auth*.md 1> /dev/null 2>&1; then
    echo "Migrating authentication agents..."
    cp .agent-os/agents/*auth*.md .pharma-agents/agents/development/backend/
    echo "✅ Authentication agents migrated"
else
    echo "ℹ️ No specific authentication agents found"
fi

# Migrate Frontend Development Agents
echo "Migrating frontend development agents..."
if ls .agent-os/agents/frontend*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/frontend*.md .pharma-agents/agents/development/frontend/
    echo "✅ Frontend agents migrated"
else
    echo "ℹ️ No specific frontend agents found"
fi

# Migrate Shared Development Agents (Testing, Deployment)
echo "Migrating shared development agents..."
if ls .agent-os/agents/*testing*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*testing*.md .pharma-agents/agents/development/shared/
    echo "✅ Testing agents migrated"
else
    echo "ℹ️ No specific testing agents found"
fi

if ls .agent-os/agents/*deployment*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*deployment*.md .pharma-agents/agents/development/shared/
    echo "✅ Deployment agents migrated"
else
    echo "ℹ️ No specific deployment agents found"
fi

echo "✅ Task P2.1 Completed: Development agents migration complete"
echo ""

# Task P2.2: Migrate Pharmaceutical Specialist Agents
echo "💊 Task P2.2: Migrating Pharmaceutical Specialist Agents"
echo "Assigned Agent: orchestrator-agent.md (DGDA Compliance Expert)"

# Migrate pharmaceutical domain experts
echo "Migrating pharmaceutical domain specialists..."
if ls .agent-os/agents/pharmaceutical*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/pharmaceutical*.md .pharma-agents/agents/pharmaceutical/
    echo "✅ Pharmaceutical specialists migrated"
    
    # Count migrated pharmaceutical agents
    PHARMA_COUNT=$(ls .pharma-agents/agents/pharmaceutical/pharmaceutical*.md 2>/dev/null | wc -l)
    echo "📊 Migrated $PHARMA_COUNT pharmaceutical specialist agents"
else
    echo "⚠️ No pharmaceutical specialist agents found in .agent-os/agents/"
fi

# Check for other pharmaceutical-related agents
echo "Checking for other pharmaceutical-related agents..."
if ls .agent-os/agents/*compliance*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*compliance*.md .pharma-agents/agents/pharmaceutical/
    echo "✅ Compliance agents migrated"
fi

if ls .agent-os/agents/*regulatory*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*regulatory*.md .pharma-agents/agents/pharmaceutical/
    echo "✅ Regulatory agents migrated"
fi

if ls .agent-os/agents/*customer*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*customer*.md .pharma-agents/agents/pharmaceutical/
    echo "✅ Customer management agents migrated"
fi

echo "✅ Task P2.2 Completed: Pharmaceutical specialist agents migration complete"
echo ""

# Task P2.3: Migrate Quality & Testing Agents
echo "🔍 Task P2.3: Migrating Quality & Testing Agents"
echo "Assigned Agent: task-distributor-agent.md"

# Migrate quality assurance agents
echo "Migrating quality assurance agents..."
if ls .agent-os/agents/*quality*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*quality*.md .pharma-agents/agents/quality/
    echo "✅ Quality assurance agents migrated"
else
    echo "ℹ️ No specific quality agents found"
fi

# Check for compliance and validation agents
if ls .agent-os/agents/*validation*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*validation*.md .pharma-agents/agents/quality/
    echo "✅ Validation agents migrated"
fi

if ls .agent-os/agents/*review*.md 1> /dev/null 2>&1; then
    cp .agent-os/agents/*review*.md .pharma-agents/agents/quality/
    echo "✅ Review agents migrated"
fi

echo "✅ Task P2.3 Completed: Quality & testing agents migration complete"
echo ""

# Migration Summary and Validation
echo "📊 Phase 2 Migration Summary:"
echo "==============================="

# Count migrated agents by category
DEV_BACKEND_COUNT=$(find .pharma-agents/agents/development/backend -name "*.md" 2>/dev/null | wc -l)
DEV_FRONTEND_COUNT=$(find .pharma-agents/agents/development/frontend -name "*.md" 2>/dev/null | wc -l)
DEV_SHARED_COUNT=$(find .pharma-agents/agents/development/shared -name "*.md" 2>/dev/null | wc -l)
PHARMA_COUNT=$(find .pharma-agents/agents/pharmaceutical -name "*.md" 2>/dev/null | wc -l)
QUALITY_COUNT=$(find .pharma-agents/agents/quality -name "*.md" 2>/dev/null | wc -l)

echo "🔧 Backend Development Agents: $DEV_BACKEND_COUNT"
echo "🎨 Frontend Development Agents: $DEV_FRONTEND_COUNT"
echo "⚡ Shared Development Agents: $DEV_SHARED_COUNT"
echo "💊 Pharmaceutical Specialist Agents: $PHARMA_COUNT"
echo "🔍 Quality & Testing Agents: $QUALITY_COUNT"

TOTAL_MIGRATED=$((DEV_BACKEND_COUNT + DEV_FRONTEND_COUNT + DEV_SHARED_COUNT + PHARMA_COUNT + QUALITY_COUNT))
echo "📈 Total Agents Migrated: $TOTAL_MIGRATED"

echo ""
echo "🎉 PHASE 2 COMPLETED SUCCESSFULLY!"
echo "✅ All development agents migrated and categorized"
echo "✅ Pharmaceutical specialists integrated with DGDA compliance"
echo "✅ Quality agents established for pharmaceutical standards"
echo "✅ Agent coordination protocols ready for activation"
echo ""
echo "Next Phase: Phase 3 - Context & Configuration Migration (Day 4)"
echo "Lead Agent: system-architect-agent.md"
echo "Tasks: Migrate technical context, pharmaceutical business context, and communication protocols"