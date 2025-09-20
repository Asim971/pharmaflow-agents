# Frontend Pharmaceutical Component Generation Prompt

## Purpose
Generate pharmaceutical-specific React.js components with DGDA compliance integration, audit trail support, and Bangladesh market optimization.

## Context Template
```
As the Frontend Development Agent for PharmaFlow, create a pharmaceutical component:

**Component Specification:**
- Component Name: {COMPONENT_NAME}
- Component Type: {COMPONENT_TYPE} (atomic, molecular, organism, template, page)
- Pharmaceutical Purpose: {PHARMACEUTICAL_PURPOSE}
- DGDA Compliance Requirements: {DGDA_REQUIREMENTS}

**Pharmaceutical Industry Context:**
- Target Users: {TARGET_USERS} (pharmaceutical admin, territory manager, field agent)
- Customer Impact: {CUSTOMER_IMPACT}
- Territory Management: {TERRITORY_CONTEXT}
- Bangladesh Market Considerations: {BANGLADESH_CONTEXT}

**Technical Specifications:**
- Props Interface: {PROPS_INTERFACE}
- State Management: {STATE_MANAGEMENT_REQUIREMENTS}
- API Integration: {API_INTEGRATION_NEEDS}
- Audit Trail: {AUDIT_TRAIL_REQUIREMENTS}

**DGDA Compliance Integration:**
- Form Validation: {FORM_VALIDATION_RULES}
- Document Handling: {DOCUMENT_REQUIREMENTS}
- Regulatory Reporting: {REPORTING_NEEDS}
- Audit Trail: {AUDIT_TRAIL_SPECIFICATIONS}

**Performance Requirements:**
- Bangladesh Internet Optimization: {PERFORMANCE_TARGETS}
- Mobile Field Team Support: {MOBILE_REQUIREMENTS}
- Offline Capabilities: {OFFLINE_REQUIREMENTS}
- Accessibility: {ACCESSIBILITY_REQUIREMENTS}
```

## Implementation Guidelines

### Component Structure Template
```typescript
// Pharmaceutical Component Implementation
import React, { useState, useEffect } from 'react';
import { usePharmaceuticalAudit } from '../hooks/usePharmaceuticalAudit';
import { useDGDACompliance } from '../hooks/useDGDACompliance';
import { PharmaceuticalTheme } from '../styles/pharmaceutical-theme';

interface {COMPONENT_NAME}Props {
  // Pharmaceutical context props
  pharmaceuticalContext: PharmaceuticalContext;
  territoryId?: string;
  customerId?: string;
  
  // DGDA compliance props
  complianceMode: 'development' | 'production';
  auditTrailEnabled: boolean;
  
  // Component-specific props
  {COMPONENT_SPECIFIC_PROPS}
}

export const {COMPONENT_NAME}: React.FC<{COMPONENT_NAME}Props> = ({
  pharmaceuticalContext,
  territoryId,
  customerId,
  complianceMode,
  auditTrailEnabled,
  ...props
}) => {
  // Pharmaceutical audit trail hook
  const { logInteraction, generateAuditEntry } = usePharmaceuticalAudit({
    component: '{COMPONENT_NAME}',
    territoryId,
    customerId,
    enabled: auditTrailEnabled
  });

  // DGDA compliance validation hook
  const { validateCompliance, complianceStatus } = useDGDACompliance({
    mode: complianceMode,
    component: '{COMPONENT_NAME}'
  });

  // Component state with pharmaceutical context
  const [componentState, setComponentState] = useState({
    // Pharmaceutical-specific state
    pharmaceuticalData: null,
    complianceValidation: null,
    auditTrail: [],
    
    // Component-specific state
    {COMPONENT_STATE}
  });

  // Pharmaceutical interaction handler
  const handlePharmaceuticalInteraction = useCallback((interaction: PharmaceuticalInteraction) => {
    // Log interaction for audit trail
    logInteraction(interaction);
    
    // Validate DGDA compliance
    const compliance = validateCompliance(interaction);
    
    // Update component state
    setComponentState(prev => ({
      ...prev,
      auditTrail: [...prev.auditTrail, generateAuditEntry(interaction)],
      complianceValidation: compliance
    }));
    
    // Handle pharmaceutical business logic
    {PHARMACEUTICAL_BUSINESS_LOGIC}
  }, [logInteraction, validateCompliance, generateAuditEntry]);

  return (
    <PharmaceuticalTheme.Container>
      {/* Pharmaceutical component implementation */}
      {COMPONENT_JSX_IMPLEMENTATION}
      
      {/* DGDA compliance indicators */}
      {complianceStatus && (
        <PharmaceuticalTheme.ComplianceIndicator status={complianceStatus} />
      )}
      
      {/* Audit trail visibility (if enabled) */}
      {auditTrailEnabled && (
        <PharmaceuticalTheme.AuditTrailSummary 
          auditEntries={componentState.auditTrail} 
        />
      )}
    </PharmaceuticalTheme.Container>
  );
};

// Pharmaceutical component metadata
{COMPONENT_NAME}.displayName = 'Pharmaceutical{COMPONENT_NAME}';
{COMPONENT_NAME}.pharmaceuticalContext = {
  industry: 'pharmaceutical',
  compliance: 'DGDA',
  market: 'Bangladesh',
  auditRequired: true
};
```

### Testing Template
```typescript
// Pharmaceutical Component Testing
import { render, screen, fireEvent } from '@testing-library/react';
import { PharmaceuticalTestProvider } from '../test-utils/pharmaceutical-provider';
import { {COMPONENT_NAME} } from './{COMPONENT_NAME}';

describe('Pharmaceutical {COMPONENT_NAME}', () => {
  const mockPharmaceuticalContext = {
    userId: 'test-user',
    territory: 'dhaka-1',
    role: 'territory-manager',
    market: 'Bangladesh'
  };

  it('should render with pharmaceutical context', () => {
    render(
      <PharmaceuticalTestProvider context={mockPharmaceuticalContext}>
        <{COMPONENT_NAME} 
          pharmaceuticalContext={mockPharmaceuticalContext}
          complianceMode="development"
          auditTrailEnabled={true}
        />
      </PharmaceuticalTestProvider>
    );

    expect(screen.getByRole('{COMPONENT_ROLE}')).toBeInTheDocument();
  });

  it('should generate audit trail for pharmaceutical interactions', () => {
    const auditSpy = jest.fn();
    render(
      <PharmaceuticalTestProvider context={mockPharmaceuticalContext} auditSpy={auditSpy}>
        <{COMPONENT_NAME} 
          pharmaceuticalContext={mockPharmaceuticalContext}
          complianceMode="development"
          auditTrailEnabled={true}
        />
      </PharmaceuticalTestProvider>
    );

    fireEvent.click(screen.getByRole('{INTERACTION_ELEMENT}'));
    
    expect(auditSpy).toHaveBeenCalledWith({
      component: '{COMPONENT_NAME}',
      interaction: '{INTERACTION_TYPE}',
      timestamp: expect.any(Date),
      userId: 'test-user',
      territory: 'dhaka-1'
    });
  });

  it('should validate DGDA compliance', () => {
    const complianceSpy = jest.fn().mockReturnValue({ valid: true });
    render(
      <PharmaceuticalTestProvider context={mockPharmaceuticalContext} complianceSpy={complianceSpy}>
        <{COMPONENT_NAME} 
          pharmaceuticalContext={mockPharmaceuticalContext}
          complianceMode="production"
          auditTrailEnabled={true}
        />
      </PharmaceuticalTestProvider>
    );

    fireEvent.click(screen.getByRole('{INTERACTION_ELEMENT}'));
    
    expect(complianceSpy).toHaveBeenCalledWith({
      component: '{COMPONENT_NAME}',
      interaction: '{INTERACTION_TYPE}',
      mode: 'production'
    });
  });
});
```

## Usage Examples

### Customer Hierarchy Component
```
Component Name: CustomerHierarchyTree
Component Type: organism
Pharmaceutical Purpose: Visualize pharmaceutical supply chain relationships
DGDA Requirements: Customer licensing validation and audit trail
Target Users: territory manager, pharmaceutical admin
Customer Impact: Improved supply chain visibility and compliance tracking
Territory Management: Multi-territory customer relationship visualization
Bangladesh Context: 928+ pharmaceutical company hierarchy management
```

### DGDA Compliance Form
```
Component Name: DGDASubmissionForm
Component Type: organism
Pharmaceutical Purpose: DGDA regulatory submission form generation
DGDA Requirements: Complete regulatory validation and submission audit
Target Users: pharmaceutical admin, regulatory affairs manager
Customer Impact: 70% reduction in DGDA submission preparation time
Territory Management: Territory-specific regulatory submission tracking
Bangladesh Context: DGDA regulatory process automation for Bangladesh market
```

### Territory Dashboard
```
Component Name: TerritoryPerformanceDashboard
Component Type: template
Pharmaceutical Purpose: Territory performance analytics and management
DGDA Requirements: Territory compliance monitoring and reporting
Target Users: territory manager, pharmaceutical admin
Customer Impact: Real-time territory performance visibility
Territory Management: Geographic territory analytics with regulatory overlay
Bangladesh Context: Bangladesh pharmaceutical market territory optimization
```

## Quality Assurance Checklist

### Pharmaceutical Standards
- [ ] Component supports pharmaceutical audit trail generation
- [ ] DGDA compliance validation integrated
- [ ] Customer hierarchy context supported
- [ ] Territory management integration included
- [ ] Bangladesh market considerations implemented

### Technical Standards
- [ ] TypeScript interfaces defined for pharmaceutical context
- [ ] Performance optimized for Bangladesh internet conditions
- [ ] Mobile-responsive for pharmaceutical field teams
- [ ] Accessibility standards met (WCAG 2.1 AA)
- [ ] Test coverage >95% with pharmaceutical scenarios

### Integration Standards
- [ ] Redux state management integration
- [ ] RTK Query API integration
- [ ] Pharmaceutical theme system compliance
- [ ] Audit trail hook integration
- [ ] DGDA compliance hook integration

---

*This prompt ensures all generated pharmaceutical components maintain industry standards, DGDA compliance, and Bangladesh market optimization.*