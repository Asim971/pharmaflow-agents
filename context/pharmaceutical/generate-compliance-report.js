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
