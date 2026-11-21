"
I represent tests for MixRigAntipatternVerification.
"
Class {
	#name : 'MixRigAntipatternVerificationTest',
	#superclass : 'StereotypeVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Classes'
}

{ #category : 'constants' }
MixRigAntipatternVerificationTest >> getTestedClass [
	^ MixRigAntipatternVerification.
]

{ #category : 'constants' }
MixRigAntipatternVerificationTest >> getVerifiedClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
MixRigAntipatternVerificationTest >> getVerifiedStereotypes [
	^ { OntoUMLMixin. }.
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testInvalidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: mixin withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: mixin.
	self assert: message verification class identicalTo: MixRigAntipatternVerification.
	self assert: message messageText equals: 'All subtypes of Mixin mixin have same rigidity.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixRig/index.html'
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testInvalidModelWithNestedMixin [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: rootMixin withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message objectReference identicalTo: rootMixin.
	self assert: message messageText equals: 'All subtypes of Mixin RootMixin have same rigidity.'
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testNestedMixinCycleTerminates [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: rootMixin withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testValidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: mixin withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testValidModelWithNestedMixin [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: rootMixin withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testVerifiedStereotypes [
	super testVerifiedStereotypes.
]

{ #category : 'tests' }
MixRigAntipatternVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
