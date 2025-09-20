const fs = require('fs').promises;
const path = require('path');

/**
 * Audit Trail Validator
 * Validates comprehensive audit logging for DGDA compliance
 */
class AuditTrailValidator {
    constructor() {
        this.auditLogDir = './.agent-os/compliance/audit-logs';
        this.validationResults = {
            logStructure: false,
            dataIntegrity: false,
            retentionPolicy: false,
            accessLogging: false,
            complianceFields: false,
            encryption: false
        };
    }

    async validateLogStructure() {
        try {
            console.log('🔍 Validating audit log structure...');
            const logFiles = await this.getLogFiles();

            if (logFiles.length === 0) {
                return { success: false, message: 'No audit log files found' };
            }

            let structureValid = true;
            for (const logFile of logFiles.slice(0, 5)) { // Check first 5 files
                const isValid = await this.validateLogFileStructure(logFile);
                if (!isValid) {
                    structureValid = false;
                    break;
                }
            }

            this.validationResults.logStructure = structureValid;
            console.log(`✅ Log structure validation ${structureValid ? 'passed' : 'failed'}`);
            return {
                success: structureValid,
                message: `Log structure ${structureValid ? 'valid' : 'invalid'}`
            };
        } catch (error) {
            console.error('❌ Log structure validation error:', error.message);
            return { success: false, message: `Structure validation failed: ${error.message}` };
        }
    }

    async validateDataIntegrity() {
        try {
            console.log('🔍 Validating audit data integrity...');
            const logFiles = await this.getLogFiles();
            let integrityValid = true;

            for (const logFile of logFiles.slice(0, 3)) {
                const entries = await this.readLogEntries(logFile);
                for (const entry of entries.slice(0, 10)) { // Check first 10 entries
                    if (!this.validateLogEntryIntegrity(entry)) {
                        integrityValid = false;
                        break;
                    }
                }
                if (!integrityValid) break;
            }

            this.validationResults.dataIntegrity = integrityValid;
            console.log(`✅ Data integrity validation ${integrityValid ? 'passed' : 'failed'}`);
            return {
                success: integrityValid,
                message: `Data integrity ${integrityValid ? 'maintained' : 'compromised'}`
            };
        } catch (error) {
            console.error('❌ Data integrity validation error:', error.message);
            return { success: false, message: `Integrity validation failed: ${error.message}` };
        }
    }

    async validateRetentionPolicy() {
        try {
            console.log('🔍 Validating audit retention policy...');
            const logFiles = await this.getLogFiles();

            // Check for log rotation (should have files from different dates)
            const fileDates = logFiles.map(file => {
                const match = file.match(/(\d{4}-\d{2}-\d{2})/);
                return match ? new Date(match[1]) : null;
            }).filter(date => date !== null);

            const uniqueDates = [...new Set(fileDates.map(d => d.toDateString()))];
            const retentionValid = uniqueDates.length >= 7; // At least 7 days of logs

            this.validationResults.retentionPolicy = retentionValid;
            console.log(`✅ Retention policy validation ${retentionValid ? 'passed' : 'failed'}`);
            return {
                success: retentionValid,
                message: `Retention policy ${retentionValid ? 'adequate' : 'insufficient'} (${uniqueDates.length} days of logs)`
            };
        } catch (error) {
            console.error('❌ Retention policy validation error:', error.message);
            return { success: false, message: `Retention validation failed: ${error.message}` };
        }
    }

    async validateAccessLogging() {
        try {
            console.log('🔍 Validating access logging...');
            const recentLogs = await this.getRecentLogEntries(100); // Last 100 entries

            // Check for access-related log entries
            const accessEntries = recentLogs.filter(entry =>
                entry.action?.includes('access') ||
                entry.action?.includes('login') ||
                entry.action?.includes('permission')
            );

            const accessLoggingValid = accessEntries.length > 0;
            this.validationResults.accessLogging = accessLoggingValid;

            console.log(`✅ Access logging validation ${accessLoggingValid ? 'passed' : 'failed'}`);
            return {
                success: accessLoggingValid,
                message: `Access logging ${accessLoggingValid ? 'active' : 'missing'} (${accessEntries.length} access entries found)`
            };
        } catch (error) {
            console.error('❌ Access logging validation error:', error.message);
            return { success: false, message: `Access logging validation failed: ${error.message}` };
        }
    }

    async validateComplianceFields() {
        try {
            console.log('🔍 Validating compliance-required fields...');
            const recentLogs = await this.getRecentLogEntries(50);

            let complianceValid = true;
            const requiredFields = [
                'timestamp', 'userId', 'action', 'resource',
                'ipAddress', 'userAgent', 'sessionId', 'complianceLevel'
            ];

            for (const entry of recentLogs) {
                for (const field of requiredFields) {
                    if (!entry.hasOwnProperty(field) || entry[field] === null || entry[field] === undefined) {
                        complianceValid = false;
                        break;
                    }
                }
                if (!complianceValid) break;
            }

            this.validationResults.complianceFields = complianceValid;
            console.log(`✅ Compliance fields validation ${complianceValid ? 'passed' : 'failed'}`);
            return {
                success: complianceValid,
                message: `Compliance fields ${complianceValid ? 'complete' : 'missing required fields'}`
            };
        } catch (error) {
            console.error('❌ Compliance fields validation error:', error.message);
            return { success: false, message: `Compliance fields validation failed: ${error.message}` };
        }
    }

    async validateEncryption() {
        try {
            console.log('🔍 Validating audit log encryption...');
            const logFiles = await this.getLogFiles();

            if (logFiles.length === 0) {
                return { success: false, message: 'No log files to validate encryption' };
            }

            // Check if logs are encrypted (basic check - should not be readable plain text)
            const sampleFile = logFiles[0];
            const content = await fs.readFile(sampleFile, 'utf8');

            // If content is valid JSON, logs are not encrypted
            // If content looks like encrypted data, they are encrypted
            let isEncrypted = false;
            try {
                JSON.parse(content.substring(0, 100)); // Try to parse first 100 chars
                isEncrypted = false; // Successfully parsed, not encrypted
            } catch {
                isEncrypted = true; // Failed to parse, likely encrypted
            }

            this.validationResults.encryption = isEncrypted;
            console.log(`✅ Encryption validation ${isEncrypted ? 'passed' : 'failed'}`);
            return {
                success: isEncrypted,
                message: `Audit logs ${isEncrypted ? 'properly encrypted' : 'not encrypted'}`
            };
        } catch (error) {
            console.error('❌ Encryption validation error:', error.message);
            return { success: false, message: `Encryption validation failed: ${error.message}` };
        }
    }

    // Helper methods
    async getLogFiles() {
        try {
            const files = await fs.readdir(this.auditLogDir);
            return files
                .filter(file => file.endsWith('.log'))
                .map(file => path.join(this.auditLogDir, file))
                .sort()
                .reverse(); // Most recent first
        } catch {
            return [];
        }
    }

    async validateLogFileStructure(filePath) {
        try {
            const content = await fs.readFile(filePath, 'utf8');
            const lines = content.split('\n').filter(line => line.trim());

            for (const line of lines.slice(0, 5)) { // Check first 5 lines
                try {
                    const entry = JSON.parse(line);
                    if (!entry.timestamp || !entry.action) {
                        return false;
                    }
                } catch {
                    return false; // Invalid JSON
                }
            }
            return true;
        } catch {
            return false;
        }
    }

    async readLogEntries(filePath) {
        try {
            const content = await fs.readFile(filePath, 'utf8');
            return content.split('\n')
                .filter(line => line.trim())
                .map(line => {
                    try {
                        return JSON.parse(line);
                    } catch {
                        return null;
                    }
                })
                .filter(entry => entry !== null);
        } catch {
            return [];
        }
    }

    async getRecentLogEntries(limit = 100) {
        const logFiles = await this.getLogFiles();
        let allEntries = [];

        for (const file of logFiles) {
            const entries = await this.readLogEntries(file);
            allEntries.push(...entries);
            if (allEntries.length >= limit) break;
        }

        return allEntries
            .sort((a, b) => new Date(b.timestamp) - new Date(a.timestamp))
            .slice(0, limit);
    }

    validateLogEntryIntegrity(entry) {
        // Check for required fields and data types
        const requiredFields = {
            timestamp: 'string',
            action: 'string',
            userId: 'string',
            resource: 'string'
        };

        for (const [field, type] of Object.entries(requiredFields)) {
            if (!entry[field] || typeof entry[field] !== type) {
                return false;
            }
        }

        // Validate timestamp format
        if (isNaN(Date.parse(entry.timestamp))) {
            return false;
        }

        return true;
    }

    async runFullValidation() {
        console.log('🚀 Starting comprehensive audit trail validation...\n');

        const validations = [
            this.validateLogStructure(),
            this.validateDataIntegrity(),
            this.validateRetentionPolicy(),
            this.validateAccessLogging(),
            this.validateComplianceFields(),
            this.validateEncryption()
        ];

        const results = await Promise.all(validations);

        const summary = {
            timestamp: new Date().toISOString(),
            overallSuccess: results.every(r => r.success),
            validationResults: this.validationResults,
            detailedResults: results,
            complianceScore: this.calculateComplianceScore()
        };

        console.log('\n📊 Audit Trail Validation Summary:');
        console.log(`Overall Status: ${summary.overallSuccess ? '✅ PASSED' : '❌ FAILED'}`);
        console.log(`Compliance Score: ${summary.complianceScore}%`);

        return summary;
    }

    calculateComplianceScore() {
        const totalValidations = Object.keys(this.validationResults).length;
        const passedValidations = Object.values(this.validationResults).filter(Boolean).length;
        return Math.round((passedValidations / totalValidations) * 100);
    }
}

module.exports = AuditTrailValidator;

// CLI execution
if (require.main === module) {
    const validator = new AuditTrailValidator();
    validator.runFullValidation()
        .then(result => {
            console.log('\n🎯 Validation Complete!');
            console.log(JSON.stringify(result)); // Output JSON for bash script capture
            process.exit(result.overallSuccess ? 0 : 1);
        })
        .catch(error => {
            console.error('❌ Validation failed:', error);
            console.log(JSON.stringify({ overallSuccess: false, error: error.message }));
            process.exit(1);
        });
}
