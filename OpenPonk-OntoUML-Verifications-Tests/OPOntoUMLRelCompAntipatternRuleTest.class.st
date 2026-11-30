"
I represent tests for RelCompAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLRelCompAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> getInvalidModel [

	| sourceA tagetA sourceB targetB associationA associationB firstGeneralization secondGeneralization |
	sourceA := self createClass: 'sourceA' withStereotype: OntoUMLKind.
	tagetA := self createClass: 'tagetA' withStereotype: OntoUMLKind.
	sourceB := self createClass: 'sourceB' withStereotype: OntoUMLSubKind.
	targetB := self createClass: 'targetB' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: tagetA withSpecific: sourceB.
	secondGeneralization := self createGeneralizationFor: tagetA withSpecific: targetB.
	associationA := self createAssociationFrom: sourceA to: tagetA.
	associationA memberEnds second lowerValue: (OPUMLLiteralInteger new value: 1).
	associationA memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	associationB := self createAssociationFrom: sourceB to: targetB.
	associationB applyStereotype: OntoUMLMediation new.
	^ {
		  associationA.
		  associationB.
		  sourceA.
		  tagetA.
		  sourceB.
		  targetB.
		  firstGeneralization.
		  secondGeneralization }
]

{ #category : 'constants' }
OPOntoUMLRelCompAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLRelCompAntipatternRule.
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> getValidModel [

	| sourceA tagetA sourceB targetB associationA associationB firstGeneralization secondGeneralization |
	sourceA := self createClass: 'sourceA' withStereotype: OntoUMLKind.
	tagetA := self createClass: 'tagetA' withStereotype: OntoUMLKind.
	sourceB := self createClass: 'sourceB' withStereotype: OntoUMLSubKind.
	targetB := self createClass: 'targetB' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: tagetA withSpecific: sourceB.
	secondGeneralization := self createGeneralizationFor: tagetA withSpecific: targetB.
	associationA := self createAssociationFrom: sourceA to: tagetA.
	associationA memberEnds second lowerValue: (OPUMLLiteralInteger new value: 0).
	associationA memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 1).
	associationB := self createAssociationFrom: sourceB to: targetB.
	associationB applyStereotype: OntoUMLMediation new.
	^ {
		  associationA.
		  associationB.
		  sourceA.
		  tagetA.
		  sourceB.
		  targetB.
		  firstGeneralization.
		  secondGeneralization }
]

{ #category : 'constants' }
OPOntoUMLRelCompAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testCheckBoundsFor [

	| firstKind secondKind firstAssociation secondAssociation testedClassInstance |
	testedClassInstance := self getTestedClass new.
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	firstAssociation := self createAssociationFrom: firstKind to: secondKind.
	firstAssociation memberEnds first lowerValue: (OPUMLLiteralInteger new value: 1).
	firstAssociation memberEnds first upperValue: (OPUMLLiteralUnlimitedNatural new value: 3).
	firstAssociation memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	firstAssociation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	secondAssociation := self createAssociationFrom: firstKind to: secondKind.
	secondAssociation memberEnds first lowerValue: (OPUMLLiteralInteger new value: 1).
	secondAssociation memberEnds first upperValue: (OPUMLLiteralUnlimitedNatural new value: 1).
	secondAssociation memberEnds second lowerValue: (OPUMLLiteralInteger new value: 0).
	secondAssociation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	self
		assert: (testedClassInstance checkBoundsFor: firstAssociation memberEnds first)
		description: 'End with upper = 3 and lower = 1 must satisfy checkBoundsFor:'.
	self
		assert: (testedClassInstance checkBoundsFor: firstAssociation memberEnds second)
		description: 'End with upper = * and lower = 2 must satisfy checkBoundsFor:'.
	self
		deny: (testedClassInstance checkBoundsFor: secondAssociation memberEnds first)
		description: 'End with upper = 1 must not satisfy checkBoundsFor:'.
	self
		deny: (testedClassInstance checkBoundsFor: secondAssociation memberEnds second)
		description: 'End with lower = 0 must not satisfy checkBoundsFor:'
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testInvalidModel [

	| associationA model result message |
	model := self getInvalidModel.
	associationA := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: associationA inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: associationA.
	self assert: message rule class identicalTo: OPOntoUMLRelCompAntipatternRule.
	self assert: message messageText equals: 'Association sourceA->tagetA is in RelComp anti-pattern with  sourceB->targetB'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelComp/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testRelCompExistsBetweenAnd [

	| model associationA associationB |
	model := self getValidModel.
	associationA := model first.
	associationB := model second.
	self
		deny: (self getTestedClass new relCompExistsBetween: associationA and: associationB)
		description: 'Valid model associations must not trigger RelComp'.

	model := self getInvalidModel.
	associationA := model first.
	associationB := model second.
	self
		assert: (self getTestedClass new relCompExistsBetween: associationA and: associationB)
		description: 'Invalid model associations must trigger RelComp'
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testRelCompExistsBetweenSameAssociation [

	| model association |
	model := self getInvalidModel.
	association := model first.
	self
		deny: (self getTestedClass new relCompExistsBetween: association and: association)
		description: 'Association compared with itself must not trigger RelComp'
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testValidModel [

	| associationA model result |
	model := self getValidModel.
	associationA := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: associationA inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelCompAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
