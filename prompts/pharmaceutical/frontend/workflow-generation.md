# Frontend Pharmaceutical Workflow Generation Prompt

## Purpose
Generate complete pharmaceutical workflow implementations with DGDA compliance integration, customer hierarchy management, and Bangladesh market optimization.

## Context Template
```
As the Frontend Workflow Agent for PharmaFlow, implement a pharmaceutical workflow:

**Workflow Specification:**
- Workflow Name: {WORKFLOW_NAME}
- Workflow Type: {WORKFLOW_TYPE} (customer management, compliance submission, territory management, marketing automation)
- Pharmaceutical Process: {PHARMACEUTICAL_PROCESS}
- DGDA Compliance Stage: {DGDA_STAGE}

**Pharmaceutical Business Context:**
- Business Objective: {BUSINESS_OBJECTIVE}
- Customer Hierarchy Impact: {CUSTOMER_HIERARCHY_IMPACT}
- Territory Management: {TERRITORY_MANAGEMENT_REQUIREMENTS}
- Bangladesh Market Context: {BANGLADESH_MARKET_CONTEXT}
- Regulatory Requirements: {REGULATORY_REQUIREMENTS}

**Workflow Steps:**
1. {WORKFLOW_STEP_1}
2. {WORKFLOW_STEP_2}
3. {WORKFLOW_STEP_3}
... {ADDITIONAL_STEPS}

**DGDA Compliance Checkpoints:**
- Checkpoint 1: {DGDA_CHECKPOINT_1}
- Checkpoint 2: {DGDA_CHECKPOINT_2}
- Final Validation: {DGDA_FINAL_VALIDATION}

**Technical Requirements:**
- State Management: {STATE_MANAGEMENT_PATTERN}
- API Integration: {API_INTEGRATION_REQUIREMENTS}
- Real-time Updates: {REALTIME_REQUIREMENTS}
- Offline Support: {OFFLINE_REQUIREMENTS}
```

## Implementation Guidelines

### Workflow State Management Template
```typescript
// Pharmaceutical Workflow State Management
interface PharmaceuticalWorkflowState {
  // Workflow identification
  workflowId: string;
  workflowType: PharmaceuticalWorkflowType;
  currentStep: number;
  totalSteps: number;
  
  // Pharmaceutical context
  pharmaceuticalContext: {
    customerId?: string;
    territoryId: string;
    hierarchyLevel: CustomerHierarchyLevel;
    dgdaRequirements: DGDARequirement[];
  };
  
  // Workflow data
  workflowData: {
    [stepId: string]: WorkflowStepData;
  };
  
  // Compliance tracking
  complianceStatus: {
    checkpoints: DGDACheckpointStatus[];
    overallStatus: ComplianceStatus;
    auditTrail: AuditTrailEntry[];
  };
  
  // Progress tracking
  progress: {
    completedSteps: number[];
    currentStepProgress: number;
    estimatedTimeRemaining: number;
    blockers: WorkflowBlocker[];
  };
}

// Workflow Actions
interface PharmaceuticalWorkflowActions {
  // Workflow navigation
  nextStep: (stepData: WorkflowStepData) => void;
  previousStep: () => void;
  jumpToStep: (stepNumber: number) => void;
  
  // Data management
  updateStepData: (stepId: string, data: WorkflowStepData) => void;
  validateStepData: (stepId: string) => ValidationResult;
  
  // Compliance management
  validateDGDACompliance: (checkpointId: string) => ComplianceResult;
  generateAuditEntry: (interaction: WorkflowInteraction) => AuditTrailEntry;
  
  // Workflow lifecycle
  startWorkflow: (workflowConfig: WorkflowConfig) => void;
  pauseWorkflow: () => void;
  resumeWorkflow: () => void;
  completeWorkflow: () => void;
  cancelWorkflow: (reason: string) => void;
}
```

### Workflow Component Template
```typescript
// Pharmaceutical Workflow Component Implementation
import React, { useState, useEffect, useCallback } from 'react';
import { usePharmaceuticalWorkflow } from '../hooks/usePharmaceuticalWorkflow';
import { useDGDACompliance } from '../hooks/useDGDACompliance';
import { usePharmaceuticalAudit } from '../hooks/usePharmaceuticalAudit';

interface PharmaceuticalWorkflowProps {
  workflowType: PharmaceuticalWorkflowType;
  pharmaceuticalContext: PharmaceuticalContext;
  onWorkflowComplete: (result: WorkflowResult) => void;
  onWorkflowCancel: (reason: string) => void;
}

export const PharmaceuticalWorkflow: React.FC<PharmaceuticalWorkflowProps> = ({
  workflowType,
  pharmaceuticalContext,
  onWorkflowComplete,
  onWorkflowCancel
}) => {
  // Workflow management hook
  const {
    workflowState,
    workflowActions,
    isLoading,
    error
  } = usePharmaceuticalWorkflow({
    type: workflowType,
    context: pharmaceuticalContext
  });

  // DGDA compliance integration
  const {
    validateCompliance,
    complianceStatus,
    generateComplianceReport
  } = useDGDACompliance({
    workflowType,
    context: pharmaceuticalContext
  });

  // Audit trail management
  const {
    logWorkflowInteraction,
    generateWorkflowAudit
  } = usePharmaceuticalAudit({
    workflowId: workflowState.workflowId,
    context: pharmaceuticalContext
  });

  // Step navigation handler
  const handleStepNavigation = useCallback(async (direction: 'next' | 'previous', stepData?: WorkflowStepData) => {
    // Log workflow interaction
    logWorkflowInteraction({
      action: `step_${direction}`,
      stepNumber: workflowState.currentStep,
      stepData
    });

    if (direction === 'next' && stepData) {
      // Validate step data
      const validation = workflowActions.validateStepData(workflowState.currentStep.toString(), stepData);
      if (!validation.isValid) {
        return; // Handle validation error
      }

      // Check DGDA compliance if required
      const complianceCheckpoint = workflowState.pharmaceuticalContext.dgdaRequirements
        .find(req => req.stepNumber === workflowState.currentStep);
      
      if (complianceCheckpoint) {
        const complianceResult = await validateCompliance(complianceCheckpoint.checkpointId);
        if (!complianceResult.isCompliant) {
          return; // Handle compliance failure
        }
      }

      // Update step data and proceed
      workflowActions.updateStepData(workflowState.currentStep.toString(), stepData);
      workflowActions.nextStep(stepData);
    } else if (direction === 'previous') {
      workflowActions.previousStep();
    }
  }, [workflowState, workflowActions, validateCompliance, logWorkflowInteraction]);

  // Workflow completion handler
  const handleWorkflowCompletion = useCallback(async () => {
    // Final DGDA compliance validation
    const finalComplianceResult = await validateCompliance('final_validation');
    if (!finalComplianceResult.isCompliant) {
      // Handle final compliance failure
      return;
    }

    // Generate final audit report
    const auditReport = generateWorkflowAudit();
    
    // Complete workflow
    workflowActions.completeWorkflow();
    
    // Generate compliance report
    const complianceReport = generateComplianceReport();
    
    // Notify parent component
    onWorkflowComplete({
      workflowId: workflowState.workflowId,
      result: 'completed',
      auditReport,
      complianceReport
    });
  }, [validateCompliance, generateWorkflowAudit, generateComplianceReport, workflowActions, onWorkflowComplete]);

  // Render current workflow step
  const renderWorkflowStep = () => {
    const StepComponent = getStepComponent(workflowState.workflowType, workflowState.currentStep);
    
    return (
      <StepComponent
        stepNumber={workflowState.currentStep}
        stepData={workflowState.workflowData[workflowState.currentStep.toString()]}
        pharmaceuticalContext={workflowState.pharmaceuticalContext}
        onStepComplete={(stepData) => handleStepNavigation('next', stepData)}
        onStepBack={() => handleStepNavigation('previous')}
        complianceStatus={complianceStatus}
      />
    );
  };

  return (
    <PharmaceuticalWorkflowContainer>
      {/* Workflow Progress Header */}
      <PharmaceuticalWorkflowProgress
        currentStep={workflowState.currentStep}
        totalSteps={workflowState.totalSteps}
        workflowType={workflowState.workflowType}
        complianceStatus={complianceStatus}
      />

      {/* Current Step Content */}
      <PharmaceuticalWorkflowContent>
        {renderWorkflowStep()}
      </PharmaceuticalWorkflowContent>

      {/* Workflow Navigation */}
      <PharmaceuticalWorkflowNavigation
        currentStep={workflowState.currentStep}
        totalSteps={workflowState.totalSteps}
        canProceed={workflowState.progress.currentStepProgress === 100}
        onPrevious={() => handleStepNavigation('previous')}
        onCancel={() => onWorkflowCancel('user_cancelled')}
        onComplete={handleWorkflowCompletion}
        isLoading={isLoading}
      />

      {/* DGDA Compliance Status */}
      <PharmaceuticalCompliancePanel
        complianceStatus={complianceStatus}
        auditTrail={workflowState.complianceStatus.auditTrail}
        workflowType={workflowState.workflowType}
      />
    </PharmaceuticalWorkflowContainer>
  );
};
```

## Workflow Types

### Customer Hierarchy Management Workflow
```
Workflow Name: CustomerHierarchyManagement
Workflow Type: customer management
Pharmaceutical Process: Multi-tier customer relationship establishment
DGDA Stage: Customer licensing validation and hierarchy compliance

Workflow Steps:
1. Customer Information Collection
2. Hierarchy Level Assignment
3. Territory Allocation
4. Licensing Verification
5. DGDA Compliance Validation
6. Relationship Establishment
7. Integration with ERP Systems

DGDA Compliance Checkpoints:
- Customer License Validation
- Territory Regulatory Compliance
- Final Customer Registration Approval
```

### DGDA Submission Workflow
```
Workflow Name: DGDASubmissionProcess
Workflow Type: compliance submission
Pharmaceutical Process: Regulatory document submission to DGDA
DGDA Stage: Complete regulatory submission lifecycle

Workflow Steps:
1. Submission Type Selection
2. Document Preparation
3. Compliance Validation
4. Internal Review
5. Document Upload
6. DGDA Submission
7. Status Tracking
8. Approval Processing

DGDA Compliance Checkpoints:
- Document Format Validation
- Content Compliance Review
- Final Submission Approval
```

### Territory Performance Management
```
Workflow Name: TerritoryPerformanceManagement
Workflow Type: territory management
Pharmaceutical Process: Territory analytics and optimization
DGDA Stage: Territory compliance monitoring

Workflow Steps:
1. Territory Selection
2. Performance Data Collection
3. Customer Analysis
4. Compliance Status Review
5. Optimization Recommendations
6. Strategy Implementation
7. Performance Tracking

DGDA Compliance Checkpoints:
- Territory Regulatory Compliance
- Customer Compliance Status
- Performance Reporting Validation
```

## Testing Template
```typescript
// Pharmaceutical Workflow Testing
describe('Pharmaceutical Workflow Integration', () => {
  const mockPharmaceuticalContext = {
    userId: 'test-user',
    territory: 'dhaka-1',
    role: 'territory-manager',
    customerId: 'customer-123'
  };

  it('should complete pharmaceutical workflow with DGDA compliance', async () => {
    const onComplete = jest.fn();
    const { getByRole, findByText } = render(
      <PharmaceuticalWorkflow
        workflowType="customer_hierarchy_management"
        pharmaceuticalContext={mockPharmaceuticalContext}
        onWorkflowComplete={onComplete}
        onWorkflowCancel={jest.fn()}
      />
    );

    // Navigate through workflow steps
    for (let step = 1; step <= 7; step++) {
      // Fill step data
      await fillWorkflowStep(step);
      
      // Proceed to next step
      fireEvent.click(getByRole('button', { name: /next/i }));
      
      // Wait for step transition
      await waitFor(() => 
        expect(findByText(`Step ${step + 1}`)).resolves.toBeInTheDocument()
      );
    }

    // Complete workflow
    fireEvent.click(getByRole('button', { name: /complete/i }));

    // Verify completion
    await waitFor(() => {
      expect(onComplete).toHaveBeenCalledWith({
        workflowId: expect.any(String),
        result: 'completed',
        auditReport: expect.any(Object),
        complianceReport: expect.any(Object)
      });
    });
  });

  it('should validate DGDA compliance at checkpoints', async () => {
    const complianceSpy = jest.fn().mockResolvedValue({ isCompliant: true });
    
    render(
      <PharmaceuticalTestProvider complianceValidator={complianceSpy}>
        <PharmaceuticalWorkflow
          workflowType="dgda_submission_process"
          pharmaceuticalContext={mockPharmaceuticalContext}
          onWorkflowComplete={jest.fn()}
          onWorkflowCancel={jest.fn()}
        />
      </PharmaceuticalTestProvider>
    );

    // Navigate to compliance checkpoint
    await navigateToStep(3); // Document compliance validation

    // Verify compliance validation called
    expect(complianceSpy).toHaveBeenCalledWith('document_format_validation');
  });
});
```

## Quality Assurance Checklist

### Pharmaceutical Workflow Standards
- [ ] Complete pharmaceutical business process implementation
- [ ] DGDA compliance checkpoints integrated
- [ ] Customer hierarchy context supported
- [ ] Territory management integration included
- [ ] Bangladesh market workflow optimization

### Technical Workflow Standards
- [ ] State management follows pharmaceutical workflow patterns
- [ ] API integration supports workflow data persistence
- [ ] Real-time updates for collaborative workflows
- [ ] Offline support for pharmaceutical field operations
- [ ] Error handling and recovery mechanisms

### Compliance Standards
- [ ] Audit trail generation for all workflow interactions
- [ ] DGDA compliance validation at required checkpoints
- [ ] Regulatory reporting capabilities integrated
- [ ] Document management with compliance tracking
- [ ] Final compliance report generation

---

*This prompt ensures all generated pharmaceutical workflows maintain industry standards, complete DGDA compliance integration, and Bangladesh market optimization.*