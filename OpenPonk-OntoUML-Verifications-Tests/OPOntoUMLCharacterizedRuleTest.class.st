"
I represent tests for CharacterizedVerification.
"
Class {
	#name : 'OPOntoUMLCharacterizedRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLCharacterizedRuleTest >> getTestedClass [
	^ OPOntoUMLCharacterizedRule.
]

{ #category : 'constants' }
OPOntoUMLCharacterizedRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLMode. OntoUMLQuality. }.
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testInvalidModel [

	| quality kind model result message |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	quality := OPUMLClass new.
	quality applyStereotype: OntoUMLQuality new.
	model := {
		         kind.
		         quality }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: quality inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: quality.
	self assert: message rule class identicalTo: OPOntoUMLCharacterizedRule.
	self assert: message messageText equals: 'OntoUMLQuality has to have at least one characterization.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/aspects/quality/index.html'
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testSelfCharacterizationValidatesOppositeEndMultiplicityWithoutCrashing [

	| mode selfCharacterization model result invalidMessages message |
	mode := self createClass: 'Belief' withStereotype: OntoUMLMode.
	selfCharacterization := self createAssociationFrom: mode to: mode.
	selfCharacterization applyStereotype: OntoUMLCharacterization new.
	model := {
		         mode.
		         selfCharacterization }.

	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mode inModel: model).
	self assertEmpty: result messages.

	selfCharacterization memberEnds first lowerValue value: 0.
	invalidMessages := self getTestedClass validate: mode inModel: model.
	self assert: invalidMessages size equals: 1.
	message := invalidMessages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: mode.
	self
		assert: message messageText
		equals: 'OntoUMLMode characterization is invalid because other end of characterization does not have multiplicity set to 1.'
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testValidModel [

	| quality association kind model result |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	quality := OPUMLClass new.
	quality applyStereotype: OntoUMLQuality new.
	association := self createAssociationFrom: kind to: quality.
	association applyStereotype: OntoUMLCharacterization new.
	model := {
		         kind.
		         quality.
		         association }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: quality inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testVerifyMultiplicityForCharacterization [

	| kind mode characterization invalidMessages message |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	mode := OPUMLClass new applyStereotype: OntoUMLMode new.
	characterization := self createAssociationFrom: kind to: mode.
	self assertEmpty: (self getTestedClass new verifyMultiplicity: mode forCharacterization: characterization).
	characterization memberEnds first lowerValue value: 0.
	invalidMessages := self getTestedClass new verifyMultiplicity: mode forCharacterization: characterization.
	self assert: invalidMessages size equals: 1.
	message := invalidMessages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: mode.
	self assert: message rule class identicalTo: OPOntoUMLCharacterizedRule.
	self
		assert: message messageText
		equals: 'OntoUMLMode characterization is invalid because other end of characterization does not have multiplicity set to 1.'
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLCharacterizedRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
