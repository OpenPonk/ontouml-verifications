"
I represent tests for RelOverAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLRelOverAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> getInvalidModel [

	| relator kind subkind firstMediation secondMediation generalization |
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	firstMediation := self createAssociationFrom: relator to: kind.
	firstMediation applyStereotype: OntoUMLMediation new.
	firstMediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	secondMediation := self createAssociationFrom: relator to: subkind.
	secondMediation applyStereotype: OntoUMLMediation new.
	generalization := self createGeneralizationFor: kind withSpecific: subkind.
	^ {
		  relator.
		  kind.
		  subkind.
		  firstMediation.
		  secondMediation.
		  generalization }
]

{ #category : 'constants' }
OPOntoUMLRelOverAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLRelOverAntipatternRule.
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> getValidModel [
	| relator firstKind secondKind firstMediation secondMediation |
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.	
	firstMediation := self createAssociationFrom: relator to: firstKind.
	firstMediation applyStereotype: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: relator to: secondKind.
	secondMediation applyStereotype: OntoUMLMediation new.
	^ { relator. firstKind. secondKind. firstMediation. secondMediation. }.
]

{ #category : 'constants' }
OPOntoUMLRelOverAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testCheckForOverlap [

	| relator mediatedObjects model testedClass |
	testedClass := self getTestedClass new.
	model := self getValidModel.
	relator := model first.
	mediatedObjects := testedClass getMediatedEndsFor: relator from: model.
	self deny: (testedClass checkForOverlap: mediatedObjects) description: 'Mediated ends of disjoint kinds must not overlap'.

	model := self getInvalidModel.
	relator := model first.
	mediatedObjects := testedClass getMediatedEndsFor: relator from: model.
	self assert: (testedClass checkForOverlap: mediatedObjects) description: 'Mediated ends of kind and its subkind must overlap'
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testCheckUpperMultiplicityFor [

	| relator mediatedObjects model testedClass |
	testedClass := self getTestedClass new.
	model := self getValidModel.
	relator := model first.
	mediatedObjects := testedClass getMediatedEndsFor: relator from: model.
	self
		deny: (testedClass checkUpperMultiplicityFor: mediatedObjects)
		description: 'Mediated ends with total upper multiplicity <= 2 must not trigger check'.

	model := self getInvalidModel.
	relator := model first.
	mediatedObjects := testedClass getMediatedEndsFor: relator from: model.
	self
		assert: (testedClass checkUpperMultiplicityFor: mediatedObjects)
		description: 'Mediated ends with total upper multiplicity > 2 must trigger check'
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testCheckUpperMultiplicityWithUnlimitedBound [

	| relator kind mediation |
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	mediation := self createAssociationFrom: relator to: kind with: OntoUMLMediation new.
	mediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	self
		assert: (self getTestedClass new checkUpperMultiplicityFor: { mediation memberEnds second })
		description: 'Mediated end with unlimited * upper bound must exceed 2'
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testGetMediatedEndsForFrom [

	| relator mediatedObjects model |
	model := self getValidModel.
	relator := model first.
	mediatedObjects := model
		                   select: [ :object | object isKindOf: OPUMLAssociation ]
		                   thenCollect: [ :association | association memberEnds second ].
	self assertCollection: (self getTestedClass new getMediatedEndsFor: relator from: model) hasSameElements: mediatedObjects
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testInvalidModel [

	| relator model result message |
	model := self getInvalidModel.
	relator := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRelOverAntipatternRule.
	self assert: message messageText equals: 'Relator relator is mediated by multiple elements with possible overlap.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelOver/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testInvalidModelForOverlappingMixins [

	| relator firstCategory secondCategory commonKind firstGeneralization secondGeneralization firstMediation secondMediation model result message |
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	commonKind := self createClass: 'CommonKind' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: commonKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: commonKind.
	firstMediation := self createAssociationFrom: relator to: firstCategory.
	firstMediation applyStereotype: OntoUMLMediation new.
	firstMediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	secondMediation := self createAssociationFrom: relator to: secondCategory.
	secondMediation applyStereotype: OntoUMLMediation new.
	model := {
		         relator.
		         firstCategory.
		         secondCategory.
		         commonKind.
		         firstGeneralization.
		         secondGeneralization.
		         firstMediation.
		         secondMediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRelOverAntipatternRule
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testValidModel [

	| relator model result |
	model := self getValidModel.
	relator := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testValidModelForDisjointMixins [

	| relator firstCategory secondCategory firstKind secondKind firstGeneralization secondGeneralization firstMediation secondMediation model result |
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: firstKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: secondKind.
	firstMediation := self createAssociationFrom: relator to: firstCategory with: OntoUMLMediation new.
	firstMediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	secondMediation := self createAssociationFrom: relator to: secondCategory with: OntoUMLMediation new.
	model := {
		         relator.
		         firstCategory.
		         secondCategory.
		         firstKind.
		         secondKind.
		         firstGeneralization.
		         secondGeneralization.
		         firstMediation.
		         secondMediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testValidModelWithNoMediations [

	| relator model result |
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	model := { relator }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelOverAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
