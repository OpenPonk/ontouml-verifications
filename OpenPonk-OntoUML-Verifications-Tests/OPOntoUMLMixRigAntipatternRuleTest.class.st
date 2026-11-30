"
I represent tests for MixRigAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLMixRigAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLMixRigAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLMixRigAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLMixRigAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLMixin. }.
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testInvalidModel [

	| kind collective mixin firstGeneralization secondGeneralization model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	firstGeneralization := self createGeneralizationFor: mixin withSpecific: kind.
	secondGeneralization := self createGeneralizationFor: mixin withSpecific: collective.
	model := {
		         kind.
		         collective.
		         mixin.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mixin inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: mixin.
	self assert: message rule class identicalTo: OPOntoUMLMixRigAntipatternRule.
	self assert: message messageText equals: 'All subtypes of Mixin mixin have same rigidity.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixRig/index.html'
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testInvalidModelWithNestedMixin [

	| rootMixin nestedMixin kind collective firstGeneralization secondGeneralization thirdGeneralization model result message |
	rootMixin := self createClass: 'RootMixin' withStereotype: OntoUMLMixin.
	nestedMixin := self createClass: 'NestedMixin' withStereotype: OntoUMLMixin.
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	collective := self createClass: 'Collective' withStereotype: OntoUMLCollective.
	firstGeneralization := self createGeneralizationFor: rootMixin withSpecific: nestedMixin.
	secondGeneralization := self createGeneralizationFor: nestedMixin withSpecific: kind.
	thirdGeneralization := self createGeneralizationFor: nestedMixin withSpecific: collective.
	model := {
		         rootMixin.
		         nestedMixin.
		         kind.
		         collective.
		         firstGeneralization.
		         secondGeneralization.
		         thirdGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: rootMixin inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message objectReference identicalTo: rootMixin.
	self assert: message messageText equals: 'All subtypes of Mixin RootMixin have same rigidity.'
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testNestedMixinCycleTerminates [

	| rootMixin nestedMixin kind phase firstGeneralization secondGeneralization thirdGeneralization fourthGeneralization model result |
	rootMixin := self createClass: 'RootMixin' withStereotype: OntoUMLMixin.
	nestedMixin := self createClass: 'NestedMixin' withStereotype: OntoUMLMixin.
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'Phase' withStereotype: OntoUMLPhase.
	firstGeneralization := self createGeneralizationFor: rootMixin withSpecific: nestedMixin.
	secondGeneralization := self createGeneralizationFor: nestedMixin withSpecific: rootMixin.
	thirdGeneralization := self createGeneralizationFor: nestedMixin withSpecific: kind.
	fourthGeneralization := self createGeneralizationFor: nestedMixin withSpecific: phase.
	model := {
		         rootMixin.
		         nestedMixin.
		         kind.
		         phase.
		         firstGeneralization.
		         secondGeneralization.
		         thirdGeneralization.
		         fourthGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: rootMixin inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testValidModel [

	| kind phase mixin firstGeneralization secondGeneralization thirdGeneralization model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'phase' withStereotype: OntoUMLPhase.
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	firstGeneralization := self createGeneralizationFor: mixin withSpecific: kind.
	secondGeneralization := self createGeneralizationFor: mixin withSpecific: phase.
	thirdGeneralization := self createGeneralizationFor: kind withSpecific: phase.
	model := {
		         kind.
		         phase.
		         mixin.
		         firstGeneralization.
		         secondGeneralization.
		         thirdGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mixin inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testValidModelWithNestedMixin [

	| rootMixin nestedMixin kind phase firstGeneralization secondGeneralization thirdGeneralization fourthGeneralization model result |
	rootMixin := self createClass: 'RootMixin' withStereotype: OntoUMLMixin.
	nestedMixin := self createClass: 'NestedMixin' withStereotype: OntoUMLMixin.
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'Phase' withStereotype: OntoUMLPhase.
	firstGeneralization := self createGeneralizationFor: rootMixin withSpecific: nestedMixin.
	secondGeneralization := self createGeneralizationFor: nestedMixin withSpecific: kind.
	thirdGeneralization := self createGeneralizationFor: nestedMixin withSpecific: phase.
	fourthGeneralization := self createGeneralizationFor: kind withSpecific: phase.
	model := {
		         rootMixin.
		         nestedMixin.
		         kind.
		         phase.
		         firstGeneralization.
		         secondGeneralization.
		         thirdGeneralization.
		         fourthGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: rootMixin inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLMixRigAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
