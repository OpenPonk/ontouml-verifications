"
I represent tests for RelSpecsAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLRelSpecAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> getInvalidModel [
	| firstKind firstSubKind secondKind secondSubKind firstAssociation secondAssociation firstGeneralization secondGeneralization |
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.	
	firstSubKind := self createClass: 'firstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'secondSubKind' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: firstKind withSpecific: firstSubKind.
	secondGeneralization := self createGeneralizationFor: secondKind withSpecific: secondSubKind.	
	firstAssociation := self createAssociationFrom: firstKind to: secondKind.
	firstAssociation applyStereotype: OntoUMLMediation new.
	secondAssociation := self createAssociationFrom: secondSubKind to: firstSubKind.
	secondAssociation applyStereotype: OntoUMLMediation new.
	^ { firstAssociation. secondAssociation. firstKind. firstSubKind. secondKind. secondSubKind.  firstGeneralization. secondGeneralization. }.
]

{ #category : 'constants' }
OPOntoUMLRelSpecAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLRelSpecAntipatternRule.
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> getValidModel [
	| firstKind firstSubKind secondKind secondSubKind thirdKind firstAssociation secondAssociation firstGeneralization secondGeneralization |
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.	
	firstSubKind := self createClass: 'firstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'secondSubKind' withStereotype: OntoUMLSubKind.
	thirdKind := self createClass: 'thirdKind' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstKind withSpecific: firstSubKind.
	secondGeneralization := self createGeneralizationFor: secondKind withSpecific: secondSubKind.	
	firstAssociation := self createAssociationFrom: firstKind to: secondKind.
	firstAssociation applyStereotype: OntoUMLMediation new.
	firstAssociation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	secondAssociation := self createAssociationFrom: firstSubKind to: thirdKind.
	secondAssociation applyStereotype: OntoUMLMediation new.
   ^ { firstAssociation. secondAssociation. firstKind. firstSubKind. secondKind. secondSubKind. thirdKind. firstGeneralization. secondGeneralization. }.
]

{ #category : 'constants' }
OPOntoUMLRelSpecAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testInvalidModel [

	| firstAssociation model result message |
	model := self getInvalidModel.
	firstAssociation := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: firstAssociation inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: firstAssociation.
	self assert: message rule class identicalTo: OPOntoUMLRelSpecAntipatternRule.
	self
		assert: message messageText
		equals: 'Association firstKind->secondKind is in RelSpecs anti-pattern with  secondSubKind->firstSubKind'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelSpec/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testRelSpecsExistsBetweenAnd [

	| firstAssociation secondAssociation model |
	model := self getValidModel.
	firstAssociation := model first.
	secondAssociation := model second.
	self
		deny: (self getTestedClass new relSpecsExistsBetween: firstAssociation and: secondAssociation)
		description: 'Valid model associations must not trigger RelSpecs'.

	model := self getInvalidModel.
	firstAssociation := model first.
	secondAssociation := model second.
	self
		assert: (self getTestedClass new relSpecsExistsBetween: firstAssociation and: secondAssociation)
		description: 'Invalid model associations must trigger RelSpecs'
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testValidModel [

	| firstAssociation model result |
	model := self getValidModel.
	firstAssociation := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: firstAssociation inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelSpecAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
