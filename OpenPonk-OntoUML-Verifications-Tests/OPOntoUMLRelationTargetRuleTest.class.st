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
OPOntoUMLRelationTargetRuleTest >> testDerivationWithInvalidTargets [

	| kindA relator plainClass mediation derivationToKind derivationToMediation derivationToPlainClass model kindMessages mediationMessages plainClassMessages |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	plainClass := OPUMLClass new name: 'Plain'.
	mediation := self createAssociationFrom: relator to: kindA with: OntoUMLMediation new.
	derivationToKind := self createAssociationFrom: relator to: kindA with: OntoUMLDerivation new.
	derivationToMediation := self createAssociationFrom: relator to: mediation with: OntoUMLDerivation new.
	derivationToPlainClass := self createAssociationFrom: relator to: plainClass with: OntoUMLDerivation new.
	model := {
		         kindA.
		         relator.
		         plainClass.
		         mediation.
		         derivationToKind.
		         derivationToMediation.
		         derivationToPlainClass }.
	kindMessages := OPOntoUMLRelationTargetRule validate: derivationToKind inModel: model.
	self assert: kindMessages size equals: 1.
	self assert: kindMessages first class identicalTo: OPValidationError.
	self assert: kindMessages first objectReference identicalTo: derivationToKind.
	self assert: kindMessages first messageText equals: 'OntoUMLKind cannot be target of OntoUMLDerivation association'.
	self
		assert: kindMessages first documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/relationships/derivation/index.html'.

	mediationMessages := OPOntoUMLRelationTargetRule validate: derivationToMediation inModel: model.
	self assert: mediationMessages size equals: 1.
	self assert: mediationMessages first messageText equals: 'OntoUMLMediation cannot be target of OntoUMLDerivation association'.

	plainClassMessages := OPOntoUMLRelationTargetRule validate: derivationToPlainClass inModel: model.
	self assert: plainClassMessages size equals: 1.
	self assert: plainClassMessages first messageText equals: 'Class cannot be target of OntoUMLDerivation association'
]

{ #category : 'tests' }
OPOntoUMLRelationTargetRuleTest >> testDerivationWithValidMaterialAndUnstereotypedAssociationTarget [

	| kindA kindB relator material plainAssociation derivationToMaterial derivationToPlainAssoc model |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'KindB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	material := self createAssociationFrom: kindA to: kindB with: OntoUMLMaterial new.
	plainAssociation := self createAssociationFrom: kindA to: kindB.
	derivationToMaterial := self createAssociationFrom: relator to: material with: OntoUMLDerivation new.
	derivationToPlainAssoc := self createAssociationFrom: relator to: plainAssociation with: OntoUMLDerivation new.
	model := {
		         kindA.
		         kindB.
		         relator.
		         material.
		         plainAssociation.
		         derivationToMaterial.
		         derivationToPlainAssoc }.
	self assertEmpty: (OPOntoUMLRelationTargetRule validate: derivationToMaterial inModel: model).
	self assertEmpty: (OPOntoUMLRelationTargetRule validate: derivationToPlainAssoc inModel: model)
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
OPOntoUMLRelationTargetRuleTest >> testNonDerivationTargetingAssociationIsInvalid [

	| kindA kindB relator material plainAssociation mediationToMaterial materialToMaterial formalToMaterial mediationToPlainAssoc model messages |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'KindB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	material := self createAssociationFrom: kindA to: kindB with: OntoUMLMaterial new.
	plainAssociation := self createAssociationFrom: kindA to: kindB.
	mediationToMaterial := self createAssociationFrom: relator to: material with: OntoUMLMediation new.
	materialToMaterial := self createAssociationFrom: kindA to: material with: OntoUMLMaterial new.
	formalToMaterial := self createAssociationFrom: kindA to: material with: OntoUMLDomainFormal new.
	mediationToPlainAssoc := self createAssociationFrom: relator to: plainAssociation with: OntoUMLMediation new.
	model := {
		         kindA.
		         kindB.
		         relator.
		         material.
		         plainAssociation.
		         mediationToMaterial.
		         materialToMaterial.
		         formalToMaterial.
		         mediationToPlainAssoc }.

	messages := OPOntoUMLRelationTargetRule validate: mediationToMaterial inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first messageText equals: 'OntoUMLMaterial cannot be target of OntoUMLMediation association'.

	messages := OPOntoUMLRelationTargetRule validate: materialToMaterial inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first messageText equals: 'OntoUMLMaterial cannot be target of OntoUMLMaterial association'.

	messages := OPOntoUMLRelationTargetRule validate: formalToMaterial inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first messageText equals: 'OntoUMLMaterial cannot be target of OntoUMLDomainFormal association'.

	messages := OPOntoUMLRelationTargetRule validate: mediationToPlainAssoc inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first messageText equals: 'Association cannot be target of OntoUMLMediation association'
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
