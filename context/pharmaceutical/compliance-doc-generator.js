const fs = require('fs').promises;
const path = require('path');

/**
 * Compliance Documentation Generator
 * Generates comprehensive DGDA compliance documentation
 */
class ComplianceDocGenerator {
    constructor() {
        this.reportsDir = path.join(__dirname, '../reports');
        this.templatesDir = path.join(__dirname, '../templates');
    }

    async generateComplianceReport(validationResults) {
        console.log('📝 Generating DGDA compliance report...');

        const reportData = {
            title: 'DGDA Compliance Validation Report',
            generatedAt: new Date().toISOString(),
            pharmaflowVersion: '1.0.0',
            complianceFramework: 'DGDA Regulatory Requirements',
            validationResults: validationResults,
            executiveSummary: this.generateExecutiveSummary(validationResults),
            detailedFindings: this.generateDetailedFindings(validationResults),
            recommendations: this.generateRecommendations(validationResults),
            complianceScore: this.calculateOverallScore(validationResults)
        };

        const reportContent = this.formatComplianceReport(reportData);
        const reportPath = path.join(this.reportsDir, `dgda-compliance-report-${Date.now()}.md`);

        await fs.mkdir(this.reportsDir, { recursive: true });
        await fs.writeFile(reportPath, reportContent, 'utf8');

        console.log(`✅ Compliance report generated: ${reportPath}`);
        return reportPath;
    }

    generateExecutiveSummary(results) {
        const overallScore = this.calculateOverallScore(results);
        const criticalIssues = this.countCriticalIssues(results);

        return {
            overallCompliance: overallScore >= 80 ? 'COMPLIANT' : 'NON-COMPLIANT',
            complianceScore: `${overallScore}%`,
            criticalIssues: criticalIssues,
            validationStatus: results.every(r => r.overallSuccess) ? 'PASSED' : 'FAILED',
            keyFindings: [
                `${results.filter(r => r.overallSuccess).length}/${results.length} validation suites passed`,
                `${criticalIssues} critical compliance issues identified`,
                overallScore >= 80 ? 'Ready for DGDA regulatory approval' : 'Requires remediation before regulatory submission'
            ]
        };
    }

    generateDetailedFindings(results) {
        const findings = {};

        results.forEach(result => {
            findings[result.validator] = {
                status: result.overallSuccess ? 'PASSED' : 'FAILED',
                complianceScore: result.complianceScore,
                passedValidations: Object.values(result.validationResults).filter(Boolean).length,
                totalValidations: Object.keys(result.validationResults).length,
                criticalIssues: this.identifyCriticalIssues(result),
                recommendations: this.generateValidatorRecommendations(result)
            };
        });

        return findings;
    }

    generateRecommendations(results) {
        const recommendations = [];

        results.forEach(result => {
            if (!result.overallSuccess) {
                const validatorRecommendations = this.generateValidatorRecommendations(result);
                recommendations.push(...validatorRecommendations);
            }
        });

        // Add general recommendations
        if (this.calculateOverallScore(results) < 80) {
            recommendations.push({
                priority: 'HIGH',
                category: 'Overall Compliance',
                action: 'Schedule urgent compliance remediation with DGDA regulatory experts',
                timeline: 'Immediate (within 24 hours)',
                impact: 'Critical for regulatory approval'
            });
        }

        return recommendations;
    }

    identifyCriticalIssues(result) {
        const criticalIssues = [];

        // Define critical validation criteria
        const criticalCriteria = {
            'DGDA API Validator': ['apiConnectivity', 'drugRegistrationEndpoint'],
            'Audit Trail Validator': ['dataIntegrity', 'complianceFields'],
            'Data Protection Validator': ['encryptionAtRest', 'encryptionInTransit', 'accessControls']
        };

        const validatorCriteria = criticalCriteria[result.validator];
        if (validatorCriteria) {
            validatorCriteria.forEach(criterion => {
                if (!result.validationResults[criterion]) {
                    criticalIssues.push({
                        criterion: criterion,
                        severity: 'CRITICAL',
                        impact: 'Regulatory non-compliance risk'
                    });
                }
            });
        }

        return criticalIssues;
    }

    generateValidatorRecommendations(result) {
        const recommendations = [];

        Object.entries(result.validationResults).forEach(([criterion, passed]) => {
            if (!passed) {
                recommendations.push({
                    priority: this.getCriterionPriority(criterion),
                    category: result.validator,
                    action: this.getCriterionAction(criterion),
                    timeline: this.getCriterionTimeline(criterion),
                    impact: this.getCriterionImpact(criterion)
                });
            }
        });

        return recommendations;
    }

    getCriterionPriority(criterion) {
        const criticalCriteria = [
            'apiConnectivity', 'drugRegistrationEndpoint', 'dataIntegrity',
            'complianceFields', 'encryptionAtRest', 'encryptionInTransit', 'accessControls'
        ];

        return criticalCriteria.includes(criterion) ? 'HIGH' : 'MEDIUM';
    }

    getCriterionAction(criterion) {
        const actions = {
            'apiConnectivity': 'Configure DGDA API credentials and test connectivity',
            'drugRegistrationEndpoint': 'Implement drug registration API integration',
            'dataIntegrity': 'Fix audit log data integrity issues',
            'complianceFields': 'Add missing compliance-required fields to audit logs',
            'encryptionAtRest': 'Configure database encryption at rest',
            'encryptionInTransit': 'Implement TLS/SSL for data in transit',
            'accessControls': 'Implement role-based access control (RBAC)',
            'logStructure': 'Fix audit log file structure and formatting',
            'retentionPolicy': 'Configure audit log retention policy',
            'dataMasking': 'Implement data masking for sensitive information',
            'auditLogging': 'Add audit logging to data operations'
        };

        return actions[criterion] || `Fix ${criterion} validation issue`;
    }

    getCriterionTimeline(criterion) {
        const timelines = {
            'apiConnectivity': 'Immediate (within 4 hours)',
            'drugRegistrationEndpoint': 'Within 24 hours',
            'dataIntegrity': 'Within 24 hours',
            'complianceFields': 'Within 12 hours',
            'encryptionAtRest': 'Within 48 hours',
            'encryptionInTransit': 'Within 24 hours',
            'accessControls': 'Within 48 hours'
        };

        return timelines[criterion] || 'Within 72 hours';
    }

    getCriterionImpact(criterion) {
        const impacts = {
            'apiConnectivity': 'Blocks all DGDA API integrations',
            'drugRegistrationEndpoint': 'Prevents drug registration workflows',
            'dataIntegrity': 'Compromises regulatory audit trail',
            'complianceFields': 'Non-compliant with DGDA requirements',
            'encryptionAtRest': 'Data security risk',
            'encryptionInTransit': 'Data transmission security risk',
            'accessControls': 'Unauthorized access risk'
        };

        return impacts[criterion] || 'Compliance risk';
    }

    calculateOverallScore(results) {
        const totalScore = results.reduce((sum, result) => sum + result.complianceScore, 0);
        return Math.round(totalScore / results.length);
    }

    countCriticalIssues(results) {
        let criticalCount = 0;

        results.forEach(result => {
            const criticalIssues = this.identifyCriticalIssues(result);
            criticalCount += criticalIssues.length;
        });

        return criticalCount;
    }

    formatComplianceReport(data) {
        return `# ${data.title}

**Generated:** ${new Date(data.generatedAt).toLocaleString()}
**PharmaFlow Version:** ${data.pharmaflowVersion}
**Compliance Framework:** ${data.complianceFramework}

## Executive Summary

**Overall Compliance Status:** ${data.executiveSummary.overallCompliance}
**Compliance Score:** ${data.executiveSummary.complianceScore}
**Critical Issues:** ${data.executiveSummary.criticalIssues}
**Validation Status:** ${data.executiveSummary.validationStatus}

### Key Findings
${data.executiveSummary.keyFindings.map(finding => `- ${finding}`).join('\n')}

## Detailed Validation Results

${Object.entries(data.detailedFindings).map(([validator, findings]) => `
### ${validator}
- **Status:** ${findings.status}
- **Compliance Score:** ${findings.complianceScore}%
- **Validations Passed:** ${findings.passedValidations}/${findings.totalValidations}
- **Critical Issues:** ${findings.criticalIssues.length}

${findings.criticalIssues.length > 0 ? '**Critical Issues:**\n' + findings.criticalIssues.map(issue =>
    `- ${issue.criterion}: ${issue.impact}`
).join('\n') : ''}

**Recommendations:**
${findings.recommendations.map(rec => `- ${rec.action} (${rec.priority})`).join('\n')}
`).join('\n')}

## Remediation Recommendations

${data.recommendations.map((rec, index) => `
### ${index + 1}. ${rec.action}
- **Priority:** ${rec.priority}
- **Category:** ${rec.category}
- **Timeline:** ${rec.timeline}
- **Impact:** ${rec.impact}
`).join('\n')}

## Compliance Score Breakdown

- **Overall Score:** ${data.complianceScore}%
- **Scoring Criteria:**
  - 90-100%: Fully DGDA Compliant
  - 80-89%: Minor Issues, Approvable
  - 70-79%: Significant Issues, Requires Remediation
  - <70%: Major Non-Compliance, Regulatory Review Required

---

*This report was automatically generated by the DGDA Compliance Gate Validation System.*
*For questions or concerns, contact the PharmaFlow Compliance Team.*
`;
    }

    async generateAuditTrailReport(auditData) {
        console.log('📝 Generating audit trail compliance report...');

        const reportContent = `# DGDA Audit Trail Compliance Report

**Generated:** ${new Date().toISOString()}

## Audit Trail Summary

**Total Audit Entries:** ${auditData.totalEntries}
**Date Range:** ${auditData.dateRange.start} to ${auditData.dateRange.end}
**Compliance Score:** ${auditData.complianceScore}%

## Key Metrics

- **Data Integrity:** ${auditData.metrics.dataIntegrity}%
- **Retention Compliance:** ${auditData.metrics.retentionCompliance}%
- **Access Logging:** ${auditData.metrics.accessLogging}%
- **Encryption Status:** ${auditData.encryptionEnabled ? 'Enabled' : 'Disabled'}

## Recent Audit Activity

${auditData.recentActivity.map(entry =>
    `- ${entry.timestamp}: ${entry.action} by ${entry.userId} on ${entry.resource}`
).join('\n')}

---

*Generated for DGDA compliance verification*
`;

        const reportPath = path.join(this.reportsDir, `audit-trail-report-${Date.now()}.md`);
        await fs.writeFile(reportPath, reportContent, 'utf8');

        console.log(`✅ Audit trail report generated: ${reportPath}`);
        return reportPath;
    }
}

module.exports = ComplianceDocGenerator;
