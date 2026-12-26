"
I represent tests for RelRigAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLRelRigAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLRelRigAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLRelRigAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLRelRigAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'tests' }
OPOntoUMLRelRigAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelRigAntipatternRuleTest >> testInvalidModel [

	| kind relator mediation model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	mediation := self createAssociationFrom: kind to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         relator.
		         mediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRelRigAntipatternRule.
	self assert: message messageText equals: 'Relator relator is directly connected to rigid element'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelRig/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelRigAntipatternRuleTest >> testValidModel [

	| kind role relator mediation generalization model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	generalization := self createGeneralizationFor: kind withSpecific: role.
	mediation := self createAssociationFrom: role to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         role.
		         relator.
		         mediation.
		         generalization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelRigAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelRigAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
