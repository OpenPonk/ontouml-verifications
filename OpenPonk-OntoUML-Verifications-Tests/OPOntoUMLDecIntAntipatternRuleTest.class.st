"
I represent tests for DecIntAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLDecIntAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLDecIntAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLDecIntAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLDecIntAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLSubKind. OntoUMLPhase. OntoUMLMode. OntoUMLRole. OntoUMLRelator.}.
]

{ #category : 'tests' }
OPOntoUMLDecIntAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLDecIntAntipatternRuleTest >> testInvalidModel [

	| firstKind secondKind subKind firstGeneralization secondGeneralization generalizationSet model result message |
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	subKind := self createClass: 'subKind' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: firstKind withSpecific: subKind.
	secondGeneralization := self createGeneralizationFor: secondKind withSpecific: subKind.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	generalizationSet isCovering: false.
	model := {
		         firstKind.
		         secondKind.
		         subKind.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: subKind inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: subKind.
	self assert: message rule class identicalTo: OPOntoUMLDecIntAntipatternRule.
	self assert: message messageText equals: 'Element subKind has more than one non-abstract parent.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/DecInt/index.html'
]

{ #category : 'tests' }
OPOntoUMLDecIntAntipatternRuleTest >> testValidModel [

	| kind role rolemixin firstGeneralization secondGeneralization model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	rolemixin := self createClass: 'rolemixin' withStereotype: OntoUMLRoleMixin.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: role.
	secondGeneralization := self createGeneralizationFor: rolemixin withSpecific: role.
	model := {
		         kind.
		         role.
		         rolemixin.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLDecIntAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLDecIntAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
