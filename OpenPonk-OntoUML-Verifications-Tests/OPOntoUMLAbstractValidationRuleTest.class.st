"
I represent abstract test class.

My responsibility lies in defining unified interface for my subclasses.
"
Class {
	#name : 'OPOntoUMLAbstractValidationRuleTest',
	#superclass : 'OPAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Rules'
}

{ #category : 'testing' }
OPOntoUMLAbstractValidationRuleTest class >> isAbstract [

	^ self == OPOntoUMLAbstractValidationRuleTest
]

{ #category : 'tests' }
OPOntoUMLAbstractValidationRuleTest >> canVerifyTest [

	self
		deny: (self getTestedClass canValidate: self getNotVerifiedClassInstance)
		description: 'Verification must not accept unsupported object type'.
	self
		assert: (self getTestedClass canValidate: self getVerifiedClassInstance)
		description: 'Verification must accept supported verified object instance'
]

{ #category : 'tests - utility' }
OPOntoUMLAbstractValidationRuleTest >> createAssociationFrom: aSource to: aEnd [

	| association |
	association := OPUMLAssociation new.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aSource.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aEnd.
	association memberEnds addAll: association ownedEnds.
	^ association
]

{ #category : 'tests - utility' }
OPOntoUMLAbstractValidationRuleTest >> createAssociationFrom: aSource to: aEnd with: aStereotype [ 
	| association |
	association := self createAssociationFrom: aSource to: aEnd.
	association applyStereotype: aStereotype.
	^ association.
]

{ #category : 'tests - utility' }
OPOntoUMLAbstractValidationRuleTest >> createClass: aName withStereotype: aStereotype [
	| result |
	result := OPUMLClass new.
	result applyStereotype: aStereotype new.
	result name: aName.
	^ result.
]

{ #category : 'tests - utility' }
OPOntoUMLAbstractValidationRuleTest >> createGeneralizationFor: aGeneral withSpecific: aSpecific [
	| generalization |
	generalization := OPUMLGeneralization new.
	generalization general: aGeneral;
	specific: aSpecific.
	^ generalization.
]

{ #category : 'constants' }
OPOntoUMLAbstractValidationRuleTest >> getNotVerifiedClass [
	^ Object.
]

{ #category : 'constants' }
OPOntoUMLAbstractValidationRuleTest >> getNotVerifiedClassInstance [
	^ self getNotVerifiedClass new.
]

{ #category : 'constants' }
OPOntoUMLAbstractValidationRuleTest >> getTestedClass [
	self subclassResponsibility.
]

{ #category : 'constants' }
OPOntoUMLAbstractValidationRuleTest >> getVerifiedClass [
	self subclassResponsibility.
]

{ #category : 'constants' }
OPOntoUMLAbstractValidationRuleTest >> getVerifiedClassInstance [
	^ self getVerifiedClass new.
]

{ #category : 'running' }
OPOntoUMLAbstractValidationRuleTest >> ruleClass [

	^ self getTestedClass
]

{ #category : 'tests' }
OPOntoUMLAbstractValidationRuleTest >> verifiedClassTest [

	self assert: self getTestedClass targetClass identicalTo: self getVerifiedClass
]
