"
I represent tests for StereotypeVerification.
"
Class {
	#name : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Rules'
}

{ #category : 'testing' }
OPOntoUMLAbstractStereotypeValidationRuleTest class >> isAbstract [

	^ self == OPOntoUMLAbstractStereotypeValidationRuleTest
]

{ #category : 'constants' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> getNotVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> getTestedClass [

	^ OPOntoUMLStereotypeValidationRule
]

{ #category : 'constants' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> getVerifiedClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> getVerifiedClassInstance [

	^ super getVerifiedClassInstance applyStereotype: self getVerifiedStereotypes first new
]

{ #category : 'constants' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> getVerifiedStereotypes [
	self subclassResponsibility.
]

{ #category : 'tests' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> testCanVerifyStereotype [

	self
		deny: (self getTestedClass canValidate: self getVerifiedClass new)
		description: 'Stereotype verification must reject verified class instance without stereotype'
]

{ #category : 'tests' }
OPOntoUMLAbstractStereotypeValidationRuleTest >> testVerifiedStereotypes [

	self assertCollection: self getTestedClass verifiedStereotypes hasSameElements: self getVerifiedStereotypes
]
