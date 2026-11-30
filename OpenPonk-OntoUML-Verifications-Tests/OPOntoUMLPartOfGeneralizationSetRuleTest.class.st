"
I represent tests for PartOfGeneralizationSetVerification.
"
Class {
	#name : 'OPOntoUMLPartOfGeneralizationSetRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> getTestedClass [
	^ OPOntoUMLPartOfGeneralizationSetRule.
]

{ #category : 'constants' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> getVerifiedStereotypes [
	^ {OntoUMLPhase.}.
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testInvalidModel [

	| phase model result message |
	phase := OPUMLClass new.
	phase applyStereotype: OntoUMLPhase new.
	model := { phase }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: phase inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: phase.
	self assert: message rule class identicalTo: OPOntoUMLPartOfGeneralizationSetRule.
	self
		assert: message messageText
		equals: 'OntoUMLPhase has to be part of one or more generalisation sets that are disjoint and complete.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/phase/index.html'
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testInvalidModelWithNonDisjointOrIncompleteGeneralizationSet [

	| kind phase generalization generalizationSet model result message |
	phase := self createClass: 'Child' withStereotype: OntoUMLPhase.
	kind := self createClass: 'Person' withStereotype: OntoUMLKind.
	generalization := self createGeneralizationFor: kind withSpecific: phase.
	generalizationSet := OPUMLGeneralizationSet new
		                     generalizations: { generalization };
		                     isDisjoint: false;
		                     isCovering: true;
		                     yourself.
	generalization generalizationSets: { generalizationSet }.
	model := {
		         kind.
		         phase.
		         generalization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLPartOfGeneralizationSetRule validate: phase inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: phase.
	self assert: message rule class identicalTo: OPOntoUMLPartOfGeneralizationSetRule.
	self
		assert: message messageText
		equals: 'OntoUMLPhase is part of one or more generalisation sets that are not disjoint or not complete.'.
	generalizationSet
		isDisjoint: true;
		isCovering: false.
	self assert: (OPOntoUMLPartOfGeneralizationSetRule validate: phase inModel: model) size equals: 1
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testValidModel [

	| kind phase generalization generalizationSet model result |
	phase := OPUMLClass new.
	phase applyStereotype: OntoUMLPhase new.
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	generalization := OPUMLGeneralization new.
	generalization general: kind.
	generalization specific: phase.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: { generalization }.
	generalizationSet isDisjoint: true.
	generalizationSet isCovering: true.
	generalization generalizationSets: { generalizationSet }.
	model := {
		         kind.
		         phase.
		         generalization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: phase inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLPartOfGeneralizationSetRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
