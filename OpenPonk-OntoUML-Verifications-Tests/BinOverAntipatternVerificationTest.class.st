"
I represent tests for BinOverAntipatternVerification.
"
Class {
	#name : 'BinOverAntipatternVerificationTest',
	#superclass : 'AbstractVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Classes'
}

{ #category : 'constants' }
BinOverAntipatternVerificationTest >> getTestedClass [
	^ BinOverAntipatternVerification.
]

{ #category : 'constants' }
BinOverAntipatternVerificationTest >> getVerifiedClass [
 ^ OPUMLAssociation.
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testCanVerify [
	self canVerifyTest. 
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testCheckBinOverForMixinsWithDisjointAncestors [
	| parentMixinA parentMixinB childMixinA childMixinB genA genB association model result |
	parentMixinA := self createClass: 'ParentMixinA' withStereotype: OntoUMLCategory.
	parentMixinB := self createClass: 'ParentMixinB' withStereotype: OntoUMLCategory.
	childMixinA := self createClass: 'ChildMixinA' withStereotype: OntoUMLCategory.
	childMixinB := self createClass: 'ChildMixinB' withStereotype: OntoUMLCategory.
	genA := self createGeneralizationFor: parentMixinA withSpecific: childMixinA.
	genB := self createGeneralizationFor: parentMixinB withSpecific: childMixinB.
	association := self createAssociationFrom: childMixinA to: childMixinB.
	model := { parentMixinA . parentMixinB . childMixinA . childMixinB . genA . genB . association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testCheckOverlapForAnd [

	| kind subkind role |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	self
		deny: (self getTestedClass basicNew checkOverlapFor: { kind } asSet and: {
					 subkind.
					 role } asSet)
		description: 'Disjoint kind and subkind/role sets must not overlap'.
	self
		assert: (self getTestedClass basicNew
				 checkOverlapFor: {
						 kind.
						 subkind } asSet
				 and: {
						 subkind.
						 role } asSet)
		description: 'Sets sharing subkind must report overlap'
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModel [

	| kind association model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	association := self createAssociationFrom: kind to: kind.
	model := {
		         kind.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: association.
	self assert: message verification class identicalTo: BinOverAntipatternVerification.
	self
		assert: message messageText
		equals: 'Both ends of the kind->kind association can be represented by the same individual: kind'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/BinOver/index.html'
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForMixinsWithOverlappingSortalDescendants [

	| firstCategory secondCategory commonKind firstGeneralization secondGeneralization association model result |
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	commonKind := self createClass: 'CommonKind' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: commonKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: commonKind.
	association := self createAssociationFrom: firstCategory to: secondCategory.
	model := {
		         firstCategory.
		         secondCategory.
		         commonKind.
		         firstGeneralization.
		         secondGeneralization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForMixinsWithSharedMixinAncestor [

	| parentCategory firstCategory secondCategory firstGeneralization secondGeneralization association model result |
	parentCategory := self createClass: 'ParentCategory' withStereotype: OntoUMLCategory.
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	firstGeneralization := self createGeneralizationFor: parentCategory withSpecific: firstCategory.
	secondGeneralization := self createGeneralizationFor: parentCategory withSpecific: secondCategory.
	association := self createAssociationFrom: firstCategory to: secondCategory.
	model := {
		         parentCategory.
		         firstCategory.
		         secondCategory.
		         firstGeneralization.
		         secondGeneralization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForNonDisjointSortals [

	| kind firstSubKind secondSubKind firstGeneralization secondGeneralization generalizationSet association model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	firstSubKind := self createClass: 'FirstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'SecondSubKind' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstSubKind.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondSubKind.
	generalizationSet := OPUMLGeneralizationSet new
		                     isDisjoint: false;
		                     yourself.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	association := self createAssociationFrom: firstSubKind to: secondSubKind.
	model := {
		         kind.
		         firstSubKind.
		         secondSubKind.
		         firstGeneralization.
		         secondGeneralization.
		         generalizationSet.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForOverlappingRelators [

	| superRelator firstRelator secondRelator firstGeneralization secondGeneralization association model result message |
	superRelator := self createClass: 'SuperRelator' withStereotype: OntoUMLRelator.
	firstRelator := self createClass: 'FirstRelator' withStereotype: OntoUMLRelator.
	secondRelator := self createClass: 'SecondRelator' withStereotype: OntoUMLRelator.
	firstGeneralization := self createGeneralizationFor: superRelator withSpecific: firstRelator.
	secondGeneralization := self createGeneralizationFor: superRelator withSpecific: secondRelator.
	association := self createAssociationFrom: firstRelator to: secondRelator.
	model := {
		         superRelator.
		         firstRelator.
		         secondRelator.
		         firstGeneralization.
		         secondGeneralization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: association.
	self assert: message verification class identicalTo: BinOverAntipatternVerification
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForSortalsWithoutGeneralizationSet [

	| kind firstSubKind secondSubKind firstGeneralization secondGeneralization association model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	firstSubKind := self createClass: 'FirstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'SecondSubKind' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstSubKind.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondSubKind.
	association := self createAssociationFrom: firstSubKind to: secondSubKind.
	model := {
		         kind.
		         firstSubKind.
		         secondSubKind.
		         firstGeneralization.
		         secondGeneralization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForSourceSpecializingTarget [

	| kind subkind generalization association model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'SubKind' withStereotype: OntoUMLSubKind.
	generalization := self createGeneralizationFor: kind withSpecific: subkind.
	association := self createAssociationFrom: subkind to: kind.
	model := {
		         kind.
		         subkind.
		         generalization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testInvalidModelForTargetSpecializingSource [

	| kind subkind generalization association model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'SubKind' withStereotype: OntoUMLSubKind.
	generalization := self createGeneralizationFor: kind withSpecific: subkind.
	association := self createAssociationFrom: kind to: subkind.
	model := {
		         kind.
		         subkind.
		         generalization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assert: result results size equals: 1.
	self assert: result results anyOne objectReference identicalTo: association
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testValidModel [

	| kind secondKind association model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'secondKind' withStereotype: OntoUMLKind.
	association := self createAssociationFrom: kind to: secondKind.
	model := {
		         kind.
		         secondKind.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testValidModelForDisjointRelators [

	| firstRelator secondRelator association model result |
	firstRelator := self createClass: 'FirstRelator' withStereotype: OntoUMLRelator.
	secondRelator := self createClass: 'SecondRelator' withStereotype: OntoUMLRelator.
	association := self createAssociationFrom: firstRelator to: secondRelator.
	model := {
		         firstRelator.
		         secondRelator.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testValidModelForDisjointSortals [

	| kind firstSubKind secondSubKind firstGeneralization secondGeneralization generalizationSet association model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	firstSubKind := self createClass: 'FirstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'SecondSubKind' withStereotype: OntoUMLSubKind.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstSubKind.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondSubKind.
	generalizationSet := OPUMLGeneralizationSet new
		                     isDisjoint: true;
		                     yourself.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	association := self createAssociationFrom: firstSubKind to: secondSubKind.
	model := {
		         kind.
		         firstSubKind.
		         secondSubKind.
		         firstGeneralization.
		         secondGeneralization.
		         generalizationSet.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testValidModelForMixinsWithDisjointSortalDescendants [

	| firstCategory secondCategory firstKind secondKind firstGeneralization secondGeneralization association model result |
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: firstKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: secondKind.
	association := self createAssociationFrom: firstCategory to: secondCategory.
	model := {
		         firstCategory.
		         secondCategory.
		         firstKind.
		         secondKind.
		         firstGeneralization.
		         secondGeneralization.
		         association }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: association withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
BinOverAntipatternVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
