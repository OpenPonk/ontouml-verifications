"
I represent tests for HetCollAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLHetCollAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLHetCollAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLHetCollAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLHetCollAntipatternRuleTest >> getVerifiedStereotypes [

	^ {
		  OntoUMLCollective.
		  OntoUMLSubKind.
		  OntoUMLRole.
		  OntoUMLPhase.
		  OntoUMLMixin.
		  OntoUMLRoleMixin.
		  OntoUMLPhaseMixin.
		  OntoUMLCategory }
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testInvalidModel [

	| firstPart secondPart collective firstComponentOf secondComponentOf model result message |
	firstPart := self createClass: 'firstPart' withStereotype: OntoUMLKind.
	secondPart := self createClass: 'secondPart' withStereotype: OntoUMLKind.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	firstComponentOf := self createAssociationFrom: collective to: firstPart.
	firstComponentOf applyStereotype: OntoUMLMemberOf new.
	secondComponentOf := self createAssociationFrom: collective to: secondPart.
	secondComponentOf applyStereotype: OntoUMLMemberOf new.
	model := {
		         firstPart.
		         secondPart.
		         collective.
		         firstComponentOf.
		         secondComponentOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: collective inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: collective.
	self assert: message rule class identicalTo: OPOntoUMLHetCollAntipatternRule.
	self assert: message messageText equals: 'Collective collective contains multiple different parts.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/HetColl/index.html'
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testInvalidModelForMixinWithCollectiveSortalChildren [

	| category collective firstPart secondPart generalization firstMemberOf secondMemberOf model result message |
	category := self createClass: 'CollectiveCategory' withStereotype: OntoUMLCategory.
	collective := self createClass: 'Collective' withStereotype: OntoUMLCollective.
	firstPart := self createClass: 'FirstPart' withStereotype: OntoUMLKind.
	secondPart := self createClass: 'SecondPart' withStereotype: OntoUMLKind.
	generalization := self createGeneralizationFor: category withSpecific: collective.
	firstMemberOf := self createAssociationFrom: category to: firstPart with: OntoUMLMemberOf new.
	secondMemberOf := self createAssociationFrom: category to: secondPart with: OntoUMLMemberOf new.
	model := {
		         category.
		         collective.
		         firstPart.
		         secondPart.
		         generalization.
		         firstMemberOf.
		         secondMemberOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: category inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message objectReference identicalTo: category.
	self assert: message messageText equals: 'Collective CollectiveCategory contains multiple different parts.'
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testInvalidModelForSubKindOfCollective [

	| collective subkind firstPart secondPart generalization firstMemberOf secondMemberOf model result message |
	collective := self createClass: 'Collective' withStereotype: OntoUMLCollective.
	subkind := self createClass: 'SubCollective' withStereotype: OntoUMLSubKind.
	firstPart := self createClass: 'FirstPart' withStereotype: OntoUMLKind.
	secondPart := self createClass: 'SecondPart' withStereotype: OntoUMLKind.
	generalization := self createGeneralizationFor: collective withSpecific: subkind.
	firstMemberOf := self createAssociationFrom: subkind to: firstPart with: OntoUMLMemberOf new.
	secondMemberOf := self createAssociationFrom: subkind to: secondPart with: OntoUMLMemberOf new.
	model := {
		         collective.
		         subkind.
		         firstPart.
		         secondPart.
		         generalization.
		         firstMemberOf.
		         secondMemberOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: subkind inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message objectReference identicalTo: subkind.
	self assert: message messageText equals: 'Collective SubCollective contains multiple different parts.'
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testIsApplicableForChildlessMixin [

	| category firstPart secondPart firstMemberOf secondMemberOf model result |
	category := self createClass: 'Category' withStereotype: OntoUMLCategory.
	firstPart := self createClass: 'FirstPart' withStereotype: OntoUMLKind.
	secondPart := self createClass: 'SecondPart' withStereotype: OntoUMLKind.
	firstMemberOf := self createAssociationFrom: category to: firstPart with: OntoUMLMemberOf new.
	secondMemberOf := self createAssociationFrom: category to: secondPart with: OntoUMLMemberOf new.
	model := {
		         category.
		         firstPart.
		         secondPart.
		         firstMemberOf.
		         secondMemberOf }.
	self
		deny: (self getTestedClass new isApplicableFor: category in: model)
		description: 'Category with no sortal children must not be treated as a collective'.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: category inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testValidModel [

	| part collective componentOf model result |
	part := self createClass: 'part' withStereotype: OntoUMLKind.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	componentOf := self createAssociationFrom: part to: collective.
	componentOf applyStereotype: OntoUMLComponentOf new.
	model := {
		         part.
		         collective.
		         componentOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: collective inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLHetCollAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
