"
I represent tests for RelationSourceVerification.
"
Class {
	#name : 'OPOntoUMLRelationSourceRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLRelationSourceRuleTest >> getTestedClass [
	^ OPOntoUMLRelationSourceRule.
]

{ #category : 'constants' }
OPOntoUMLRelationSourceRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testDerivationWithInvalidSources [

	| kindA kindB relator material plainAssociation kindDerivation reversedDerivation plainAssocDerivation model kindMessages reversedMessages plainAssocMessages |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'KindB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	material := self createAssociationFrom: kindA to: kindB with: OntoUMLMaterial new.
	plainAssociation := self createAssociationFrom: kindA to: kindB.
	kindDerivation := self createAssociationFrom: kindA to: material with: OntoUMLDerivation new.
	reversedDerivation := self createAssociationFrom: material to: relator with: OntoUMLDerivation new.
	plainAssocDerivation := self createAssociationFrom: plainAssociation to: material with: OntoUMLDerivation new.
	model := {
		         kindA.
		         kindB.
		         relator.
		         material.
		         plainAssociation.
		         kindDerivation.
		         reversedDerivation.
		         plainAssocDerivation }.
	kindMessages := OPOntoUMLRelationSourceRule validate: kindDerivation inModel: model.
	self assert: kindMessages size equals: 1.
	self assert: kindMessages first class identicalTo: OPValidationError.
	self assert: kindMessages first objectReference identicalTo: kindDerivation.
	self assert: kindMessages first messageText equals: 'OntoUMLKind cannot be source of OntoUMLDerivation association'.
	self
		assert: kindMessages first documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/relationships/derivation/index.html'.

	reversedMessages := OPOntoUMLRelationSourceRule validate: reversedDerivation inModel: model.
	self assert: reversedMessages size equals: 1.
	self assert: reversedMessages first messageText equals: 'OntoUMLMaterial cannot be source of OntoUMLDerivation association'.

	plainAssocMessages := OPOntoUMLRelationSourceRule validate: plainAssocDerivation inModel: model.
	self assert: plainAssocMessages size equals: 1.
	self assert: plainAssocMessages first messageText equals: 'Association cannot be source of OntoUMLDerivation association'
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testDerivationWithValidRelatorAndSubKindSource [

	| kindA kindB relator subRelator generalization material directDerivation subKindDerivation model |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'KindB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	subRelator := self createClass: 'SubRelator' withStereotype: OntoUMLSubKind.
	generalization := self createGeneralizationFor: relator withSpecific: subRelator.
	material := self createAssociationFrom: kindA to: kindB with: OntoUMLMaterial new.
	directDerivation := self createAssociationFrom: relator to: material with: OntoUMLDerivation new.
	subKindDerivation := self createAssociationFrom: subRelator to: material with: OntoUMLDerivation new.
	model := {
		         kindA.
		         kindB.
		         relator.
		         subRelator.
		         generalization.
		         material.
		         directDerivation.
		         subKindDerivation }.
	self assertEmpty: (OPOntoUMLRelationSourceRule validate: directDerivation inModel: model).
	self assertEmpty: (OPOntoUMLRelationSourceRule validate: subKindDerivation inModel: model)
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testInvalidModel [

	| collective quality association model result message |
	collective := OPUMLClass new.
	collective applyStereotype: OntoUMLCollective new.
	quality := OPUMLClass new.
	quality applyStereotype: OntoUMLQuality new.
	association := self createAssociationFrom: quality to: collective.
	association applyStereotype: OntoUMLMemberOf new.
	model := {
		         collective.
		         quality.
		         association }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelationSourceRule validate: association inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: association.
	self assert: message rule class identicalTo: OPOntoUMLRelationSourceRule.
	self assert: message messageText equals: 'OntoUMLQuality cannot be source of OntoUMLMemberOf association'.
	self
		assert: message documentationReference
		equals: 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/memberOf/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testNonDerivationWithUnstereotypedAssociationSourceIsInvalid [

	| kindA kindB plainAssociation mediation model messages |
	kindA := self createClass: 'KindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'KindB' withStereotype: OntoUMLKind.
	plainAssociation := self createAssociationFrom: kindA to: kindB.
	mediation := self createAssociationFrom: plainAssociation to: kindA with: OntoUMLMediation new.
	model := {
		         kindA.
		         kindB.
		         plainAssociation.
		         mediation }.
	messages := OPOntoUMLRelationSourceRule validate: mediation inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first class identicalTo: OPValidationError.
	self assert: messages first objectReference identicalTo: mediation.
	self assert: messages first messageText equals: 'Association cannot be source of OntoUMLMediation association'
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testValidModel [

	| collective quality association model result |
	collective := OPUMLClass new.
	collective applyStereotype: OntoUMLCollective new.
	quality := OPUMLClass new.
	quality applyStereotype: OntoUMLQuality new.
	association := self createAssociationFrom: collective to: quality.
	association applyStereotype: OntoUMLMemberOf new.
	model := {
		         collective.
		         quality.
		         association }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelationSourceRule validate: association inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testValidSources [

	| dictionary |
	dictionary := self getTestedClass validSources.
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
OPOntoUMLRelationSourceRuleTest >> testValidSourcesFor [

	| methodList associations |
	methodList := (OPOntoUMLRelationSourceRule class localMethods collect: [ :method | method selector ]) select: [ :methodName |
		              methodName matchesRegex: 'validSourcesFor.*' ].
	self denyEmpty: methodList.
	associations := methodList collect: [ :methodName |
			                | association |
			                association := OPOntoUMLRelationSourceRule class >> methodName asSymbol valueWithReceiver: nil arguments: #(  ).
			                self assert: association class identicalTo: Association.
			                self
				                assert: association key isClass
				                description: 'Relation source specification key must be a stereotype class'.
			                self assert: association value class identicalTo: Array.
			                association ].
	self assertCollection: (associations collect: #key) hasSameElements: self getTestedClass validSources keys
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifySkipsAssociationWithoutStereotype [

	| collective quality association model |
	collective := self createClass: 'Team' withStereotype: OntoUMLCollective.
	quality := self createClass: 'Size' withStereotype: OntoUMLQuality.
	association := self createAssociationFrom: quality to: collective.
	model := {
		         collective.
		         quality.
		         association }.
	self assertEmpty: (OPOntoUMLRelationSourceRule validate: association inModel: model)
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifySkipsEndWithoutStereotype [

	| unstereotypedClass collective association model result |
	unstereotypedClass := OPUMLClass new.
	collective := self createClass: 'Team' withStereotype: OntoUMLCollective.
	association := self createAssociationFrom: unstereotypedClass to: collective with: OntoUMLMemberOf new.
	model := {
		         unstereotypedClass.
		         collective.
		         association }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelationSourceRule validate: association inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifySubKindWithInvalidParentNoParentAndCycle [

	| kind orphanSubKind invalidParentSubKind cycleSubKindA cycleSubKindB member genToKind genCycle1 genCycle2 assocOrphan assocInvalid assocCycle model |
	kind := self createClass: 'Person' withStereotype: OntoUMLKind.
	orphanSubKind := self createClass: 'Orphan' withStereotype: OntoUMLSubKind.
	invalidParentSubKind := self createClass: 'Adult' withStereotype: OntoUMLSubKind.
	cycleSubKindA := self createClass: 'CycleA' withStereotype: OntoUMLSubKind.
	cycleSubKindB := self createClass: 'CycleB' withStereotype: OntoUMLSubKind.
	member := self createClass: 'Item' withStereotype: OntoUMLKind.
	genToKind := self createGeneralizationFor: kind withSpecific: invalidParentSubKind.
	genCycle1 := self createGeneralizationFor: cycleSubKindB withSpecific: cycleSubKindA.
	genCycle2 := self createGeneralizationFor: cycleSubKindA withSpecific: cycleSubKindB.
	assocOrphan := self createAssociationFrom: orphanSubKind to: member with: OntoUMLMemberOf new.
	assocInvalid := self createAssociationFrom: invalidParentSubKind to: member with: OntoUMLMemberOf new.
	assocCycle := self createAssociationFrom: cycleSubKindA to: member with: OntoUMLMemberOf new.
	model := {
		         kind.
		         orphanSubKind.
		         invalidParentSubKind.
		         cycleSubKindA.
		         cycleSubKindB.
		         member.
		         genToKind.
		         genCycle1.
		         genCycle2.
		         assocOrphan.
		         assocInvalid.
		         assocCycle }.
	self assert: (OPOntoUMLRelationSourceRule validate: assocOrphan inModel: model) size equals: 1.
	self assert: (OPOntoUMLRelationSourceRule validate: assocInvalid inModel: model) size equals: 1.
	self assert: (OPOntoUMLRelationSourceRule validate: assocCycle inModel: model) size equals: 1
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifySubKindWithValidParentAndTransitiveParent [

	| collective directSubKind nestedSubKind member directGen nestedGen directAssociation nestedAssociation model |
	collective := self createClass: 'Group' withStereotype: OntoUMLCollective.
	directSubKind := self createClass: 'Team' withStereotype: OntoUMLSubKind.
	nestedSubKind := self createClass: 'SportsTeam' withStereotype: OntoUMLSubKind.
	member := self createClass: 'Person' withStereotype: OntoUMLKind.
	directGen := self createGeneralizationFor: collective withSpecific: directSubKind.
	nestedGen := self createGeneralizationFor: directSubKind withSpecific: nestedSubKind.
	directAssociation := self createAssociationFrom: directSubKind to: member with: OntoUMLMemberOf new.
	nestedAssociation := self createAssociationFrom: nestedSubKind to: member with: OntoUMLMemberOf new.
	model := {
		         collective.
		         directSubKind.
		         nestedSubKind.
		         member.
		         directGen.
		         nestedGen.
		         directAssociation.
		         nestedAssociation }.
	self assertEmpty: (OPOntoUMLRelationSourceRule validate: directAssociation inModel: model).
	self assertEmpty: (OPOntoUMLRelationSourceRule validate: nestedAssociation inModel: model)
]

{ #category : 'tests' }
OPOntoUMLRelationSourceRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
