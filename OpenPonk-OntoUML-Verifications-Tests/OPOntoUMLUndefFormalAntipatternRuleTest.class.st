"
Verifies detection algorithms and diagnostic results for the OntoUML Undefined Formal antipattern.
"
Class {
	#name : 'OPOntoUMLUndefFormalAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLUndefFormalAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLUndefFormalAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLUndefFormalAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLUndefFormalAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLDomainFormal. }.
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testAssociationEndpointDoesNotCrashAndReportsWarning [

	| firstKind secondKind material formalToAssociation formalFromAssociation model forwardMessages reverseMessages |
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	firstKind ownedAttributes: { OPUMLProperty new }.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	material := self createAssociationFrom: firstKind to: secondKind with: OntoUMLMaterial new.
	formalToAssociation := self createAssociationFrom: firstKind to: material with: OntoUMLDomainFormal new.
	formalFromAssociation := self createAssociationFrom: material to: firstKind with: OntoUMLDomainFormal new.
	model := {
		         firstKind.
		         secondKind.
		         material.
		         formalToAssociation.
		         formalFromAssociation }.
	self deny: (self getTestedClass new attributesExistFor: material) description: 'Association must report no owned attributes'.

	forwardMessages := self getTestedClass validate: formalToAssociation inModel: model.
	self assert: forwardMessages size equals: 1.
	self assert: forwardMessages first class identicalTo: OPValidationWarning.
	self assert: forwardMessages first objectReference identicalTo: formalToAssociation.

	reverseMessages := self getTestedClass validate: formalFromAssociation inModel: model.
	self assert: reverseMessages size equals: 1.
	self assert: reverseMessages first class identicalTo: OPValidationWarning.
	self assert: reverseMessages first objectReference identicalTo: formalFromAssociation
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testAttributesExistFor [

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
OPOntoUMLUndefFormalAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testInvalidModel [

	| firstKind secondKind firstAssociation model result message |
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	firstAssociation := self createAssociationFrom: firstKind to: secondKind.
	firstAssociation applyStereotype: OntoUMLDomainFormal new.
	model := {
		         firstKind.
		         secondKind.
		         firstAssociation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: firstAssociation inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: firstAssociation.
	self assert: message rule class identicalTo: OPOntoUMLUndefFormalAntipatternRule.
	self
		assert: message messageText
		equals:
		'Formal association firstKind->secondKind joins two elements and one or both of the elements don''t have attribute/quality.'.
	self
		assert: message documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/UndefFormal/index.html'
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testQualitiesExistForInModel [

	| kind quality characterisation model |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	model := { kind }.
	self
		deny: (self getTestedClass new qualitiesExistFor: kind inModel: model)
		description: 'Class without characterizing quality must report no qualities'.

	quality := self createClass: 'quality' withStereotype: OntoUMLQuality.
	characterisation := self createAssociationFrom: kind to: quality.
	characterisation applyStereotype: OntoUMLCharacterization new.
	model := {
		         kind.
		         characterisation.
		         quality }.
	self
		assert: (self getTestedClass new qualitiesExistFor: kind inModel: model)
		description: 'Class connected by characterization to quality must report existing qualities'
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testValidModel [

	| firstKind secondKind quality domainFormal characterisation model result |
	firstKind := self createClass: 'firstKind' withStereotype: OntoUMLKind.
	firstKind ownedAttributes: { OPUMLProperty new }.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	quality := self createClass: 'quality' withStereotype: OntoUMLQuality.
	domainFormal := self createAssociationFrom: firstKind to: secondKind.
	domainFormal applyStereotype: OntoUMLDomainFormal new.
	characterisation := self createAssociationFrom: secondKind to: quality.
	characterisation applyStereotype: OntoUMLCharacterization new.
	model := {
		         firstKind.
		         secondKind.
		         domainFormal.
		         characterisation.
		         quality }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: domainFormal inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLUndefFormalAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
