"
I represent tests for RelCompAntipatternVerification.
"
Class {
	#name : 'RelCompAntipatternVerificationTest',
	#superclass : 'AbstractVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Classes'
}

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> getInvalidModel [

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
RelCompAntipatternVerificationTest >> getTestedClass [
	^ RelCompAntipatternVerification.
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> getValidModel [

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
RelCompAntipatternVerificationTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testCheckBoundsFor [

	| firstKind secondKind firstAssociation secondAssociation testedClassInstance |
	testedClassInstance := self getTestedClass basicNew.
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
RelCompAntipatternVerificationTest >> testInvalidModel [

	| associationA model result message |
	model := self getInvalidModel.
	associationA := model first.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: associationA withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: associationA.
	self assert: message verification class identicalTo: RelCompAntipatternVerification.
	self assert: message messageText equals: 'Association sourceA->tagetA is in RelComp anti-pattern with  sourceB->targetB'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelComp/index.html'
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testRelCompExistsBetweenAnd [

	| model associationA associationB |
	model := self getValidModel.
	associationA := model first.
	associationB := model second.
	self
		deny: (self getTestedClass basicNew relCompExistsBetween: associationA and: associationB)
		description: 'Valid model associations must not trigger RelComp'.

	model := self getInvalidModel.
	associationA := model first.
	associationB := model second.
	self
		assert: (self getTestedClass basicNew relCompExistsBetween: associationA and: associationB)
		description: 'Invalid model associations must trigger RelComp'
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testRelCompExistsBetweenSameAssociation [

	| model association |
	model := self getInvalidModel.
	association := model first.
	self
		deny: (self getTestedClass basicNew relCompExistsBetween: association and: association)
		description: 'Association compared with itself must not trigger RelComp'
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testValidModel [

	| associationA model result |
	model := self getValidModel.
	associationA := model first.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: associationA withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
RelCompAntipatternVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
