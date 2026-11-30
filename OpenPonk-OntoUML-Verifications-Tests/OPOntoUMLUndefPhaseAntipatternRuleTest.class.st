"
I represent tests for UndefPhaseAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLUndefPhaseAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLUndefPhaseAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLGeneralizationSet.
]

{ #category : 'constants' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> getVerifiedClassInstance [
	| parent child gen gs |
	parent := OPUMLClass new name: 'Parent'.
	parent applyStereotype: OntoUMLKind new.
	child := OPUMLClass new name: 'Child'.
	child applyStereotype: OntoUMLPhase new.
	gen := OPUMLGeneralization new
		general: parent;
		specific: child.
	gs := OPUMLGeneralizationSet new.
	gs generalizations add: gen.
	^ gs
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testAspectsExistForInModel [

	| kind quality characterisation model |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	model := { kind }.
	self
		deny: (self getTestedClass new aspectsExistFor: kind inModel: model)
		description: 'Class without characterizing aspect must report no aspects'.

	quality := self createClass: 'quality' withStereotype: OntoUMLQuality.
	characterisation := self createAssociationFrom: kind to: quality.
	characterisation applyStereotype: OntoUMLCharacterization new.
	model := {
		         kind.
		         characterisation.
		         quality }.
	self
		assert: (self getTestedClass new aspectsExistFor: kind inModel: model)
		description: 'Class connected by characterization to quality must report existing aspects'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testAttributesExistFor [

	| kind |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	self
		deny: (self getTestedClass new attributesExistFor: kind)
		description: 'Class without ownedAttributes must report no attributes'.
	kind ownedAttributes: { OPUMLProperty new }.
	self
		assert: (self getTestedClass new attributesExistFor: kind)
		description: 'Class with ownedAttribute must report existing attributes'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testCanVerify [
	self canVerifyTest
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testCanVerifyRejectsEmptyGeneralizationSet [

	self
		deny: (self getTestedClass canValidate: OPUMLGeneralizationSet new)
		description: 'Empty generalization set must not be verifiable by UndefPhase'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testCanVerifyRejectsMixinGeneral [

	| category phase generalization generalizationSet |
	category := self createClass: 'Category' withStereotype: OntoUMLCategory.
	phase := self createClass: 'Phase' withStereotype: OntoUMLPhase.
	generalization := self createGeneralizationFor: category withSpecific: phase.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: { generalization }.
	self
		deny: (self getTestedClass canValidate: generalizationSet)
		description: 'Generalization set with MixinClass general must not be verifiable by UndefPhase'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testCanVerifyRejectsNonPhaseSpecific [

	| kind subkind generalization generalizationSet |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'SubKind' withStereotype: OntoUMLSubKind.
	generalization := self createGeneralizationFor: kind withSpecific: subkind.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: { generalization }.
	self
		deny: (self getTestedClass canValidate: generalizationSet)
		description: 'Generalization set with non-Phase specific must not be verifiable by UndefPhase'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testInvalidModel [

	| kind phase generalization generalizationSet model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'phase' withStereotype: OntoUMLPhase.
	generalization := self createGeneralizationFor: kind withSpecific: phase.
	generalizationSet := OPUMLGeneralizationSet new.
	generalization generalizationSets: { generalizationSet }.
	model := {
		         kind.
		         phase.
		         generalization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: generalizationSet inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: phase.
	self assert: message rule class identicalTo: OPOntoUMLUndefPhaseAntipatternRule.
	self assert: message messageText equals: 'Parents of phase phase don''t have any attributes or qualities.'.
	self
		assert: message documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/UndefPhase/index.html'
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testInvalidModelWithMultipleUncharacterizedPhases [

	| kind firstPhase secondPhase firstGeneralization secondGeneralization generalizationSet model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	firstPhase := self createClass: 'FirstPhase' withStereotype: OntoUMLPhase.
	secondPhase := self createClass: 'SecondPhase' withStereotype: OntoUMLPhase.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstPhase.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondPhase.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	model := {
		         kind.
		         firstPhase.
		         secondPhase.
		         firstGeneralization.
		         secondGeneralization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: generalizationSet inModel: model).
	self assert: result messages size equals: 2.
	self assertCollection: (result messages collect: #objectReference) hasSameElements: {
			firstPhase.
			secondPhase }
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testValidModel [

	| kind phase generalization quality characterisation generalizationSet model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'phase' withStereotype: OntoUMLPhase.
	quality := self createClass: 'quality' withStereotype: OntoUMLQuality.
	generalization := self createGeneralizationFor: kind withSpecific: phase.
	characterisation := self createAssociationFrom: kind to: quality.
	characterisation applyStereotype: OntoUMLCharacterization new.
	generalizationSet := OPUMLGeneralizationSet new.
	generalization generalizationSets: { generalizationSet }.
	model := {
		         kind.
		         phase.
		         generalization.
		         characterisation.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: generalizationSet inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testValidModelWithSingleUncharacterizedPhase [

	| kind firstPhase secondPhase firstGeneralization secondGeneralization generalizationSet model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	firstPhase := self createClass: 'FirstPhase' withStereotype: OntoUMLPhase.
	firstPhase ownedAttributes: { OPUMLProperty new }.
	secondPhase := self createClass: 'SecondPhase' withStereotype: OntoUMLPhase.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstPhase.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondPhase.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	model := {
		         kind.
		         firstPhase.
		         secondPhase.
		         firstGeneralization.
		         secondGeneralization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: generalizationSet inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLUndefPhaseAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
