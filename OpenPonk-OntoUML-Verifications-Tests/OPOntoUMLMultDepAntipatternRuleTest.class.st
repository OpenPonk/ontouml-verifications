"
I represent tests for MultDepAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLMultDepAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLMultDepAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLMultDepAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLMultDepAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLKind. OntoUMLQuantity. OntoUMLCollective. OntoUMLRole. OntoUMLPhase. OntoUMLSubKind. OntoUMLCategory. OntoUMLMixin. OntoUMLRoleMixin.}.
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testCanVerify [
	self canVerifyTest. 
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testInvalidModel [

	| kind secondKind collective firstMediation secondMediation model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	firstMediation := self createAssociationFrom: kind to: secondKind.
	firstMediation applyStereotype: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: kind to: collective.
	secondMediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         secondKind.
		         collective.
		         firstMediation.
		         secondMediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: kind inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: kind.
	self assert: message rule class identicalTo: OPOntoUMLMultDepAntipatternRule.
	self assert: message messageText equals: 'Sortal kind is directly connected to two or more mediations.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MultDep/index.html'
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testValidModel [

	| kind secondKind collective firstMediation secondAssociation model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	firstMediation := self createAssociationFrom: kind to: secondKind.
	firstMediation applyStereotype: OntoUMLMediation new.
	secondAssociation := self createAssociationFrom: kind to: collective.
	model := {
		         kind.
		         secondKind.
		         collective.
		         firstMediation.
		         secondAssociation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: secondKind inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testValidModelForNonSortal [

	| category firstRelator secondRelator firstMediation secondMediation model result |
	category := self createClass: 'Category' withStereotype: OntoUMLCategory.
	firstRelator := self createClass: 'FirstRelator' withStereotype: OntoUMLRelator.
	secondRelator := self createClass: 'SecondRelator' withStereotype: OntoUMLRelator.
	firstMediation := self createAssociationFrom: firstRelator to: category with: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: secondRelator to: category with: OntoUMLMediation new.
	model := {
		         category.
		         firstRelator.
		         secondRelator.
		         firstMediation.
		         secondMediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: category inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testValidModelWithRelatorHierarchy [

	| superRelator subRelator kind role generalization firstMediation secondMediation roleGeneralization model result |
	superRelator := self createClass: 'SuperRelator' withStereotype: OntoUMLRelator.
	subRelator := self createClass: 'SubRelator' withStereotype: OntoUMLRelator.
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	role := self createClass: 'Role' withStereotype: OntoUMLRole.
	generalization := self createGeneralizationFor: superRelator withSpecific: subRelator.
	roleGeneralization := self createGeneralizationFor: kind withSpecific: role.
	firstMediation := self createAssociationFrom: superRelator to: role with: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: subRelator to: role with: OntoUMLMediation new.
	model := {
		         superRelator.
		         subRelator.
		         kind.
		         role.
		         generalization.
		         roleGeneralization.
		         firstMediation.
		         secondMediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLMultDepAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
