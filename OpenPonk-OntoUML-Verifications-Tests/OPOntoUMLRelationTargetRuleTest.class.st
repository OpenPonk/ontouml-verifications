"
I represent tests for RelationTargetVerification.
"
Class {
	#name : 'OPOntoUMLRelationTargetRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLRelationTargetRuleTest >> getTestedClass [
	^ OPOntoUMLRelationTargetRule.
]

{ #category : 'constants' }
OPOntoUMLRelationTargetRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testInvalidModel [

	| mode quality association model result message |
	mode := OPUMLClass new.
	mode applyStereotype: OntoUMLMode new.
	quality := OPUMLClass new.
	quality applyStereotype: OntoUMLQuality new.
	association := self createAssociationFrom: quality to: mode.
	association applyStereotype: OntoUMLContainment new.
	model := {
		         mode.
		         quality.
		         association }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelationTargetRule validate: association inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: association.
	self assert: message rule class identicalTo: OPOntoUMLRelationTargetRule.
	self assert: message messageText equals: 'OntoUMLMode cannot be target of OntoUMLContainment association'.
	self
		assert: message documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/containment/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testValidModel [

	| mode quantity association model result |
	mode := OPUMLClass new.
	mode applyStereotype: OntoUMLMode new.
	quantity := OPUMLClass new.
	quantity applyStereotype: OntoUMLQuantity new.
	association := self createAssociationFrom: mode to: quantity.
	association applyStereotype: OntoUMLContainment new.
	model := {
		         mode.
		         quantity.
		         association }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelationTargetRule validate: association inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testValidTargets [

	| dictionary |
	dictionary := self getTestedClass validTargets.
	self assert: dictionary class identicalTo: Dictionary.
	self assertCollection: dictionary keys hasSameElements: {
			OntoUMLCharacterization.
			OntoUMLComponentOf.
			OntoUMLContainment.
			OntoUMLDerivation.
			OntoUMLDomainFormal.
			OntoUMLMaterial.
			OntoUMLMediation.
			OntoUMLMemberOf.
			OntoUMLSubCollectionOf.
			OntoUMLSubQuantityOf }.
	self assert: (dictionary at: OntoUMLDomainFormal) class identicalTo: Array.
	self denyEmpty: (dictionary at: OntoUMLDomainFormal)
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testValidTargetsFor [

	| methodList associations |
	methodList := (OPOntoUMLRelationTargetRule class localMethods collect: [ :method | method selector ]) select: [ :methodName |
		              methodName matchesRegex: 'validTargetsFor.*' ].
	self denyEmpty: methodList.
	associations := methodList collect: [ :methodName |
			                | association |
			                association := OPOntoUMLRelationTargetRule class >> methodName asSymbol valueWithReceiver: nil arguments: #(  ).
			                self assert: association class identicalTo: Association.
			                self
				                assert: association key isClass
				                description: 'Relation target specification key must be a stereotype class'.
			                self assert: association value class identicalTo: Array.
			                association ].
	self assertCollection: (associations collect: #key) hasSameElements: self getTestedClass validTargets keys
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifySkipsAssociationWithoutStereotype [

	| mode quality association model |
	mode := self createClass: 'Symptom' withStereotype: OntoUMLMode.
	quality := self createClass: 'Weight' withStereotype: OntoUMLQuality.
	association := self createAssociationFrom: quality to: mode.
	model := {
		         mode.
		         quality.
		         association }.
	self assertEmpty: (OPOntoUMLRelationTargetRule validate: association inModel: model)
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifySkipsEndWithoutStereotype [

	| quantity unstereotypedClass association model |
	quantity := self createClass: 'Water' withStereotype: OntoUMLQuantity.
	unstereotypedClass := OPUMLClass new.
	association := self createAssociationFrom: quantity to: unstereotypedClass with: OntoUMLContainment new.
	model := {
		         quantity.
		         unstereotypedClass.
		         association }.
	self assertEmpty: (OPOntoUMLRelationTargetRule validate: association inModel: model)
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifySubKindWithValidAndInvalidParent [

	| quantity kind validSubKind invalidSubKind container genValid genInvalid validAssociation invalidAssociation model |
	quantity := self createClass: 'Liquid' withStereotype: OntoUMLQuantity.
	kind := self createClass: 'Person' withStereotype: OntoUMLKind.
	validSubKind := self createClass: 'Wine' withStereotype: OntoUMLSubKind.
	invalidSubKind := self createClass: 'Adult' withStereotype: OntoUMLSubKind.
	container := self createClass: 'Bottle' withStereotype: OntoUMLKind.
	genValid := self createGeneralizationFor: quantity withSpecific: validSubKind.
	genInvalid := self createGeneralizationFor: kind withSpecific: invalidSubKind.
	validAssociation := self createAssociationFrom: container to: validSubKind with: OntoUMLContainment new.
	invalidAssociation := self createAssociationFrom: container to: invalidSubKind with: OntoUMLContainment new.
	model := {
		         quantity.
		         kind.
		         validSubKind.
		         invalidSubKind.
		         container.
		         genValid.
		         genInvalid.
		         validAssociation.
		         invalidAssociation }.
	self assertEmpty: (OPOntoUMLRelationTargetRule validate: validAssociation inModel: model).
	self assert: (OPOntoUMLRelationTargetRule validate: invalidAssociation inModel: model) size equals: 1
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
