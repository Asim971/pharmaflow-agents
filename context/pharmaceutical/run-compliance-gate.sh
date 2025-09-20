#!/bin/bash

# DGDA Compliance Gate Runner
# Executes all compliance validations for DGDA regulatory requirements

echo "🔒 Running DGDA Compliance Gate Validation..."
echo "📋 Executing comprehensive regulatory compliance checks"

# Set script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPLIANCE_DIR="$SCRIPT_DIR"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Validation results
VALIDATION_RESULTS=()
OVERALL_SUCCESS=true

# Function to run Node.js validator
run_validator() {
    local validator_name="$1"
    local validator_file="$2"
    local description="$3"

    echo -e "\n${BLUE}🔍 Running $validator_name...${NC}"
    echo "$description"

    if [ ! -f "$validator_file" ]; then
        echo -e "${RED}❌ Validator file not found: $validator_file${NC}"
        VALIDATION_RESULTS+=("{\"validator\":\"$validator_name\",\"overallSuccess\":false,\"error\":\"File not found\"}")
        OVERALL_SUCCESS=false
        return 1
    fi

    # Run the validator and capture both exit code and JSON output
    local output
    local exit_code
    output=$(node "$validator_file" 2>&1)
    exit_code=$?

    # Extract the last line which should be the JSON result
    local json_result
    json_result=$(echo "$output" | tail -n 1)

    # Check if the JSON is valid
    if echo "$json_result" | jq . >/dev/null 2>&1; then
        # Valid JSON, add to results
        VALIDATION_RESULTS+=("$json_result")
        local success
        success=$(echo "$json_result" | jq -r '.overallSuccess')
        if [ "$success" = "true" ]; then
            echo -e "${GREEN}✅ $validator_name PASSED${NC}"
        else
            echo -e "${RED}❌ $validator_name FAILED${NC}"
            OVERALL_SUCCESS=false
        fi
    else
        # Invalid JSON, create error result
        echo -e "${RED}❌ $validator_name FAILED - Invalid output${NC}"
        VALIDATION_RESULTS+=("{\"validator\":\"$validator_name\",\"overallSuccess\":false,\"error\":\"Invalid validator output\"}")
        OVERALL_SUCCESS=false
    fi

    # Show the output (excluding the JSON line)
    echo "$output" | head -n -1
}

# Run all validators
echo "🚀 Starting DGDA Compliance Validation Suite..."

# 1. DGDA API Integration Validator
run_validator \
    "DGDA API Validator" \
    "$COMPLIANCE_DIR/validation/dgda-api-validator.js" \
    "Validates DGDA API connectivity, endpoints, and integration requirements"

# 2. Audit Trail Validator
run_validator \
    "Audit Trail Validator" \
    "$COMPLIANCE_DIR/validation/audit-trail-validator.js" \
    "Validates comprehensive audit logging and data integrity for regulatory compliance"

# 3. Data Protection Validator
run_validator \
    "Data Protection Validator" \
    "$COMPLIANCE_DIR/validation/data-protection-validator.js" \
    "Validates encryption, access controls, and data protection measures"

# Generate compliance report
echo -e "\n${BLUE}📝 Generating Compliance Report...${NC}"

# Write validation results to a temporary file
TEMP_RESULTS_FILE="$COMPLIANCE_DIR/temp-validation-results.json"
printf '%s\n' "${VALIDATION_RESULTS[@]}" > "$TEMP_RESULTS_FILE"

REPORT_SCRIPT="$COMPLIANCE_DIR/validation/generate-compliance-report.js"
cat > "$REPORT_SCRIPT" << 'REPORT_EOF'
const ComplianceDocGenerator = require('./compliance-doc-generator');
const fs = require('fs').promises;

// Read actual validation results from temp file
async function readValidationResults() {
    try {
        const content = await fs.readFile('./temp-validation-results.json', 'utf8');
        const lines = content.trim().split('\n');
        return lines.map(line => JSON.parse(line));
    } catch (error) {
        console.error('Error reading validation results:', error);
        return [];
    }
}

async function generateReport() {
    const actualResults = await readValidationResults();
    const generator = new ComplianceDocGenerator();
    const reportPath = await generator.generateComplianceReport(actualResults);
    console.log(`Compliance report generated: ${reportPath}`);
}

generateReport().catch(console.error);
REPORT_EOF

node "$REPORT_SCRIPT"

# Clean up temp file
rm -f "$TEMP_RESULTS_FILE"

# Final summary
echo -e "\n${BLUE}📊 DGDA Compliance Gate Validation Complete${NC}"
echo "=========================================="

if [ "$OVERALL_SUCCESS" = true ]; then
    echo -e "${GREEN}✅ DGDA COMPLIANCE GATE: PASSED${NC}"
    echo "🎉 System is DGDA compliant and ready for regulatory approval"
    exit 0
else
    echo -e "${RED}❌ DGDA COMPLIANCE GATE: FAILED${NC}"
    echo "⚠️  Critical compliance issues found - remediation required"
    echo "📋 Check compliance reports for detailed findings"
    exit 1
fi
