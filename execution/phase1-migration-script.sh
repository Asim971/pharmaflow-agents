# Migration Execution Script - Phase 1
# PharmaFlow Agent Coordination System

echo "🚀 Starting PharmaFlow Migration Phase 1: Preparation & Backup"
echo "Migration Orchestrator: Orchestrator Agent (Pharmaceutical Prompt Builder)"
echo "Technical Lead: System Architect Agent"
echo "Coordination Lead: Task Distributor Agent"
echo ""

# Task P1.1: Create Migration Backups
echo "📦 Task P1.1: Creating Migration Backups"
echo "Assigned Agent: system-architect-agent.md"

# Create timestamped backups
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
echo "Creating backups with timestamp: $TIMESTAMP"

# Backup existing structures
echo "Backing up .agent-os directory..."
cp -r .agent-os .agent-os.backup.$TIMESTAMP

echo "Backing up Pharma_App/.specify directory..."
cp -r Pharma_App/.specify Pharma_App/.specify.backup.$TIMESTAMP

echo "Backing up frontend/.specify directory..."
if [ -d "frontend/.specify" ]; then
    cp -r frontend/.specify frontend/.specify.backup.$TIMESTAMP
    echo "Frontend .specify backup created"
else
    echo "Frontend .specify directory not found - skipping"
fi

# Create migration inventory files
echo "Creating migration inventory files..."
find .agent-os -type f > .pharma-agents/migration-inventory-agent-os.txt
find Pharma_App/.specify -type f > .pharma-agents/migration-inventory-backend.txt
if [ -d "frontend/.specify" ]; then
    find frontend/.specify -type f > .pharma-agents/migration-inventory-frontend.txt
fi

echo "✅ Task P1.1 Completed: Migration backups created successfully"
echo ""

# Task P1.2: Complete Directory Structure Setup
echo "📁 Task P1.2: Completing Directory Structure Setup"
echo "Assigned Agent: system-architect-agent.md"

# Create missing pharmaceutical agent directories
echo "Creating pharmaceutical development agent directories..."
mkdir -p .pharma-agents/agents/development/backend
mkdir -p .pharma-agents/agents/development/frontend  
mkdir -p .pharma-agents/agents/development/shared
mkdir -p .pharma-agents/agents/pharmaceutical
mkdir -p .pharma-agents/agents/quality

# Create pharmaceutical context directories
echo "Creating pharmaceutical context directories..."
mkdir -p .pharma-agents/context/pharmaceutical
mkdir -p .pharma-agents/context/business

# Create enhanced coordination directories
echo "Creating enhanced coordination directories..."
mkdir -p .pharma-agents/coordination/communication
mkdir -p .pharma-agents/coordination/synchronization

# Create pharmaceutical workflow directories
echo "Creating pharmaceutical workflow directories..."
mkdir -p .pharma-agents/workflows/development-workflows
mkdir -p .pharma-agents/workflows/pharmaceutical-workflows
mkdir -p .pharma-agents/workflows/quality-workflows

# Create execution and monitoring directories
echo "Creating execution and monitoring directories..."
mkdir -p .pharma-agents/execution/setup-guides
mkdir -p .pharma-agents/execution/task-execution
mkdir -p .pharma-agents/execution/monitoring

# Create integration directories
echo "Creating integration directories..."
mkdir -p .pharma-agents/integration/frontend-backend
mkdir -p .pharma-agents/integration/external-systems
mkdir -p .pharma-agents/integration/testing

# Create template directories
echo "Creating template directories..."
mkdir -p .pharma-agents/templates/agent-templates
mkdir -p .pharma-agents/templates/task-templates
mkdir -p .pharma-agents/templates/documentation-templates
mkdir -p .pharma-agents/templates/reporting-templates

echo "✅ Task P1.2 Completed: Directory structure setup complete"
echo ""

# Validation
echo "🔍 Validating Phase 1 Completion..."
echo "Checking backup integrity..."
if [ -d ".agent-os.backup.$TIMESTAMP" ] && [ -d "Pharma_App/.specify.backup.$TIMESTAMP" ]; then
    echo "✅ Backups created successfully"
else
    echo "❌ Backup validation failed"
    exit 1
fi

echo "Checking directory structure..."
if [ -d ".pharma-agents/agents/pharmaceutical" ] && [ -d ".pharma-agents/workflows/pharmaceutical-workflows" ]; then
    echo "✅ Directory structure validation passed"
else
    echo "❌ Directory structure validation failed"
    exit 1
fi

echo ""
echo "🎉 PHASE 1 COMPLETED SUCCESSFULLY!"
echo "✅ Migration backups created with timestamp: $TIMESTAMP"
echo "✅ Complete directory structure established"
echo "✅ Ready to proceed to Phase 2: Core Agent Migration"
echo ""
echo "Next Phase: Phase 2 - Core Agent Migration (Day 2-3)"
echo "Lead Agent: task-distributor-agent.md"
echo "Tasks: Migrate development, pharmaceutical, and quality agents"