const crypto = require('crypto');
const fs = require('fs').promises;

/**
 * Regulatory Data Protection Validator
 * Validates data protection measures for DGDA compliance
 */
class DataProtectionValidator {
    constructor() {
        this.validationResults = {
            encryptionAtRest: false,
            encryptionInTransit: false,
            dataMasking: false,
            accessControls: false,
            dataRetention: false,
            auditLogging: false
        };
    }

    async validateEncryptionAtRest() {
        try {
            console.log('🔍 Validating encryption at rest...');
            // Check for database encryption implementation
            // Look for encryption functions, encrypted tables, and RLS policies
            const encryptionIndicators = [
                '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/database/migrations/010_data_encryption.sql',
                '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/database/migrations/014_deployment_migration.sql'
            ];

            let encryptionFound = false;
            for (const file of encryptionIndicators) {
                if (await this.checkFileExists(file)) {
                    const content = await fs.readFile(file, 'utf8');
                    if (content.includes('encrypt_sensitive_data') &&
                        content.includes('pgcrypto') &&
                        content.includes('ROW LEVEL SECURITY')) {
                        encryptionFound = true;
                        break;
                    }
                }
            }

            // Also check for encryption environment variables
            const envPath = '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/.env.development';
            if (await this.checkFileExists(envPath)) {
                const envContent = await fs.readFile(envPath, 'utf8');
                if (envContent.includes('ENCRYPTION_KEY') && envContent.includes('AUDIT_ENCRYPTION_KEY')) {
                    encryptionFound = true;
                }
            }

            this.validationResults.encryptionAtRest = encryptionFound;
            console.log(`✅ Encryption at rest validation ${encryptionFound ? 'passed' : 'failed'}`);
            return {
                success: encryptionFound,
                message: `Encryption at rest ${encryptionFound ? 'implemented' : 'not implemented'}`
            };
        } catch (error) {
            console.error('❌ Encryption at rest validation error:', error.message);
            return { success: false, message: `Encryption validation failed: ${error.message}` };
        }
    }

    async validateEncryptionInTransit() {
        try {
            console.log('🔍 Validating encryption in transit...');
            // Check for HTTPS server implementation and SSL certificates
            const serverFile = '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/src/index.ts';
            const envPath = '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/.env.development';
            const sslDir = '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/ssl';

            let encryptionInTransit = false;

            // Check server implementation for HTTPS
            if (await this.checkFileExists(serverFile)) {
                const serverContent = await fs.readFile(serverFile, 'utf8');
                if (serverContent.includes('https.createServer') &&
                    serverContent.includes('ssl/key.pem') &&
                    serverContent.includes('ssl/cert.pem')) {
                    encryptionInTransit = true;
                }
            }

            // Check environment configuration
            if (await this.checkFileExists(envPath)) {
                const envContent = await fs.readFile(envPath, 'utf8');
                if (envContent.includes('USE_HTTPS=true') &&
                    envContent.includes('HTTPS_PORT=3443')) {
                    encryptionInTransit = true;
                }
            }

            // Check SSL certificate directory
            if (await this.checkFileExists(sslDir)) {
                const sslFiles = await fs.readdir(sslDir);
                if (sslFiles.includes('key.pem') && sslFiles.includes('cert.pem')) {
                    encryptionInTransit = true;
                }
            }

            this.validationResults.encryptionInTransit = encryptionInTransit;
            console.log(`✅ Encryption in transit validation ${encryptionInTransit ? 'passed' : 'failed'}`);
            return {
                success: encryptionInTransit,
                message: `Encryption in transit ${encryptionInTransit ? 'implemented' : 'not implemented'}`
            };
        } catch (error) {
            console.error('❌ Encryption in transit validation error:', error.message);
            return { success: false, message: `Encryption in transit validation failed: ${error.message}` };
        }
    }

    async validateDataMasking() {
        try {
            console.log('🔍 Validating data masking implementation...');
            // Check for data masking in sensitive data handling
            const sensitiveDataFiles = [
                './src/services/user.service.js',
                './src/services/customer.service.js',
                './src/services/compliance.service.js'
            ];

            let maskingFound = false;
            for (const file of sensitiveDataFiles) {
                if (await this.checkFileExists(file)) {
                    const content = await fs.readFile(file, 'utf8');
                    if (content.includes('mask') || content.includes('redact') ||
                        content.includes('anonymize') || content.includes('pseudonymize')) {
                        maskingFound = true;
                        break;
                    }
                }
            }

            this.validationResults.dataMasking = maskingFound;
            console.log(`✅ Data masking validation ${maskingFound ? 'passed' : 'failed'}`);
            return {
                success: maskingFound,
                message: `Data masking ${maskingFound ? 'implemented' : 'not implemented'}`
            };
        } catch (error) {
            console.error('❌ Data masking validation error:', error.message);
            return { success: false, message: `Data masking validation failed: ${error.message}` };
        }
    }

    async validateAccessControls() {
        try {
            console.log('🔍 Validating access controls...');
            // Check for role-based access control implementation
            // Use absolute paths to ensure consistency regardless of working directory
            const basePath = '/home/asim/Apps/Asim\'s_New_Projects/Pharma_App/Pharma_App/src';
            const authFiles = [
                `${basePath}/auth/middleware.ts`,
                `${basePath}/middleware/user-rbac.middleware.ts`,
                `${basePath}/routes/user.routes.ts`,
                `${basePath}/models/user.ts`
            ];

            let accessControlFound = false;
            for (const file of authFiles) {
                if (await this.checkFileExists(file)) {
                    const content = await fs.readFile(file, 'utf8');
                    if (content.includes('role') && content.includes('permission') &&
                        (content.includes('RBAC') || content.includes('authorize') || 
                         content.includes('requirePermissions') || content.includes('requireRoles'))) {
                        accessControlFound = true;
                        break;
                    }
                }
            }

            this.validationResults.accessControls = accessControlFound;
            console.log(`✅ Access controls validation ${accessControlFound ? 'passed' : 'failed'}`);
            return {
                success: accessControlFound,
                message: `Access controls ${accessControlFound ? 'implemented' : 'not implemented'}`
            };
        } catch (error) {
            console.error('❌ Access controls validation error:', error.message);
            return { success: false, message: `Access controls validation failed: ${error.message}` };
        }
    }

    async validateDataRetention() {
        try {
            console.log('🔍 Validating data retention policies...');
            // Check for data retention configuration
            const configFiles = [
                './src/config/compliance.config.js',
                './src/services/data-retention.service.js',
                './database/migrations/'
            ];

            let retentionPolicyFound = false;
            for (const configPath of configFiles) {
                if (configPath.includes('/')) {
                    // Directory check
                    try {
                        const files = await fs.readdir(configPath.replace('/database/migrations/', './database/migrations/'));
                        for (const file of files) {
                            if (file.includes('retention') || file.includes('cleanup')) {
                                retentionPolicyFound = true;
                                break;
                            }
                        }
                    } catch {
                        // Directory doesn't exist, continue
                    }
                } else if (await this.checkFileExists(configPath)) {
                    const content = await fs.readFile(configPath, 'utf8');
                    if (content.includes('retention') || content.includes('cleanup') ||
                        content.includes('archive')) {
                        retentionPolicyFound = true;
                        break;
                    }
                }
            }

            this.validationResults.dataRetention = retentionPolicyFound;
            console.log(`✅ Data retention validation ${retentionPolicyFound ? 'passed' : 'failed'}`);
            return {
                success: retentionPolicyFound,
                message: `Data retention ${retentionPolicyFound ? 'configured' : 'not configured'}`
            };
        } catch (error) {
            console.error('❌ Data retention validation error:', error.message);
            return { success: false, message: `Data retention validation failed: ${error.message}` };
        }
    }

    async validateAuditLogging() {
        try {
            console.log('🔍 Validating audit logging for data operations...');
            // Check if data operations are logged
            const serviceFiles = [
                './src/services/user.service.js',
                './src/services/customer.service.js',
                './src/services/compliance.service.js'
            ];

            let auditLoggingFound = false;
            for (const file of serviceFiles) {
                if (await this.checkFileExists(file)) {
                    const content = await fs.readFile(file, 'utf8');
                    if (content.includes('audit') && content.includes('log') &&
                        (content.includes('createAuditLog') || content.includes('logActivity'))) {
                        auditLoggingFound = true;
                        break;
                    }
                }
            }

            this.validationResults.auditLogging = auditLoggingFound;
            console.log(`✅ Audit logging validation ${auditLoggingFound ? 'passed' : 'failed'}`);
            return {
                success: auditLoggingFound,
                message: `Audit logging ${auditLoggingFound ? 'implemented' : 'not implemented'}`
            };
        } catch (error) {
            console.error('❌ Audit logging validation error:', error.message);
            return { success: false, message: `Audit logging validation failed: ${error.message}` };
        }
    }

    // Helper method
    async checkFileExists(filePath) {
        try {
            await fs.access(filePath);
            return true;
        } catch {
            return false;
        }
    }

    async runFullValidation() {
        console.log('🚀 Starting comprehensive data protection validation...\n');

        const validations = [
            this.validateEncryptionAtRest(),
            this.validateEncryptionInTransit(),
            this.validateDataMasking(),
            this.validateAccessControls(),
            this.validateDataRetention(),
            this.validateAuditLogging()
        ];

        const results = await Promise.all(validations);

        const summary = {
            timestamp: new Date().toISOString(),
            overallSuccess: results.every(r => r.success),
            validationResults: this.validationResults,
            detailedResults: results,
            complianceScore: this.calculateComplianceScore()
        };

        console.log('\n📊 Data Protection Validation Summary:');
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

module.exports = DataProtectionValidator;

// CLI execution
if (require.main === module) {
    const validator = new DataProtectionValidator();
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
