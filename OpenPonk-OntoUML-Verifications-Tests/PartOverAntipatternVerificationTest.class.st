"
I represent tests for PartOverAntipatternVerification.
"
Class {
	#name : 'PartOverAntipatternVerificationTest',
	#superclass : 'StereotypeVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Classes'
}

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> getInvalidModel [
	| wholeA wholeB part parent generalizationA generalizationB componentOfA componentOfB |
	wholeA := self createClass: 'wholeA' withStereotype: OntoUMLSubKind.
	wholeB := self createClass: 'wholeB' withStereotype: OntoUMLSubKind.	
	part := self createClass: 'part' withStereotype: OntoUMLKind.	
	parent := self createClass: 'parent' withStereotype: OntoUMLKind.	
	componentOfA := self createAssociationFrom: wholeA to: part.
	componentOfA applyStereotype: OntoUMLComponentOf new.
	componentOfB := self createAssociationFrom: wholeB to: part.
	componentOfB applyStereotype: OntoUMLComponentOf new.
	generalizationA := self createGeneralizationFor: parent withSpecific: wholeA.
	generalizationB := self createGeneralizationFor: parent withSpecific: wholeB.
	^ { part. wholeA. wholeB. parent. generalizationA. generalizationB. componentOfA. componentOfB. }.
]

{ #category : 'constants' }
PartOverAntipatternVerificationTest >> getTestedClass [
	^ PartOverAntipatternVerification.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> getValidModel [
	| wholeA wholeB part parentA parentB generalizationA generalizationB componentOfA componentOfB |
	wholeA := self createClass: 'wholeA' withStereotype: OntoUMLSubKind.
	wholeB := self createClass: 'wholeB' withStereotype: OntoUMLSubKind.	
	part := self createClass: 'part' withStereotype: OntoUMLKind.	
	parentA := self createClass: 'parentA' withStereotype: OntoUMLKind.	
	parentB := self createClass: 'parentB' withStereotype: OntoUMLKind.	
	componentOfA := self createAssociationFrom: wholeA to: part.
	componentOfA applyStereotype: OntoUMLComponentOf new.
	componentOfB := self createAssociationFrom: wholeB to: part.
	componentOfB applyStereotype: OntoUMLComponentOf new.
	generalizationA := self createGeneralizationFor: parentA withSpecific: wholeA.
	generalizationB := self createGeneralizationFor: parentB withSpecific: wholeB.
	^ { part. wholeA. wholeB. parentA. parentB. generalizationA. generalizationB. componentOfA. componentOfB. }.
]

{ #category : 'constants' }
PartOverAntipatternVerificationTest >> getVerifiedClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
PartOverAntipatternVerificationTest >> getVerifiedStereotypes [
	^ { OntoUMLKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLSubKind. OntoUMLPhase. OntoUMLRole. OntoUMLRoleMixin. OntoUMLCategory. OntoUMLMixin. }.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testCheckForOverlap [

	| model part mediatedEnds testedClassInstance |
	testedClassInstance := self getTestedClass basicNew.
	model := self getValidModel.
	part := model first.
	mediatedEnds := testedClassInstance getPartWholeAssociationsFor: part from: model.
	self
		deny: (testedClassInstance checkForOverlap: mediatedEnds)
		description: 'Part shared by disjoint wholes must not report overlap'.

	model := self getInvalidModel.
	part := model first.
	mediatedEnds := testedClassInstance getPartWholeAssociationsFor: part from: model.
	self
		assert: (testedClassInstance checkForOverlap: mediatedEnds)
		description: 'Part shared by wholes with common supertype must report overlap'
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testCheckUpperMultiplicityFor [

	| model part mediatedEnds testedClassInstance |
	testedClassInstance := self getTestedClass basicNew.
	model := self getValidModel.
	part := model first.
	mediatedEnds := (testedClassInstance getPartWholeAssociationsFor: part from: model) select: [ :end |
		                end memberEnds second upper = 1 ].
	mediatedEnds := { mediatedEnds first }.
	self
		deny: (testedClassInstance checkUpperMultiplicityFor: mediatedEnds)
		description: 'Single part-whole association with upper bound 1 must not trigger upper multiplicity check'.

	model := self getInvalidModel.
	part := model first.
	mediatedEnds := testedClassInstance getPartWholeAssociationsFor: part from: model.
	self
		assert: (testedClassInstance checkUpperMultiplicityFor: mediatedEnds)
		description: 'Multiple part-whole associations summing >= 2 must trigger upper multiplicity check'
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testCheckUpperMultiplicityWithUnlimitedBound [

	| whole part componentOf |
	whole := self createClass: 'Whole' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	componentOf := self createAssociationFrom: whole to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	self
		assert: (self getTestedClass basicNew checkUpperMultiplicityFor: { componentOf })
		description: 'Part-whole association with unlimited * upper bound must satisfy multiplicity check'
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testGetPartWholeAssociationsForFrom [

	| wholeA wholeB partA partB association partWholeAssociationA partWholeAssociationB model testedClassInstance |
	testedClassInstance := self getTestedClass basicNew.
	wholeA := self createClass: 'wholeA' withStereotype: OntoUMLKind.
	wholeB := self createClass: 'wholeB' withStereotype: OntoUMLKind.
	partA := self createClass: 'partA' withStereotype: OntoUMLKind.
	partB := self createClass: 'partB' withStereotype: OntoUMLKind.
	association := self createAssociationFrom: wholeA to: partA.
	partWholeAssociationA := self createAssociationFrom: wholeA to: partA with: OntoUMLComponentOf new.
	partWholeAssociationB := self createAssociationFrom: wholeB to: partA with: OntoUMLComponentOf new.
	model := {
		         wholeA.
		         wholeB.
		         partA.
		         partB.
		         association.
		         partWholeAssociationA.
		         partWholeAssociationB }.
	self assertCollection: (testedClassInstance getPartWholeAssociationsFor: partA from: model) hasSameElements: {
			partWholeAssociationA.
			partWholeAssociationB }.
	self assertEmpty: (testedClassInstance getPartWholeAssociationsFor: partB from: model)
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testInvalidModel [

	| part model result message |
	model := self getInvalidModel.
	part := model first.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: part withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: part.
	self assert: message verification class identicalTo: PartOverAntipatternVerification.
	self assert: message messageText equals: 'part is part of multiple wholes that have possible overlap.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/PartOver/index.html'
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testInvalidModelForOverlappingMixinWholes [

	| firstCategory secondCategory commonKind part firstGeneralization secondGeneralization firstComponentOf secondComponentOf model result message |
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	commonKind := self createClass: 'CommonKind' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: commonKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: commonKind.
	firstComponentOf := self createAssociationFrom: firstCategory to: part with: OntoUMLComponentOf new.
	secondComponentOf := self createAssociationFrom: secondCategory to: part with: OntoUMLComponentOf new.
	model := {
		         firstCategory.
		         secondCategory.
		         commonKind.
		         part.
		         firstGeneralization.
		         secondGeneralization.
		         firstComponentOf.
		         secondComponentOf }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: part withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message objectReference identicalTo: part.
	self assert: message verification class identicalTo: PartOverAntipatternVerification
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testValidModel [

	| part model result |
	model := self getValidModel.
	part := model first.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: part withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testValidModelForDisjointMixinWholes [

	| firstCategory secondCategory firstKind secondKind part firstGeneralization secondGeneralization firstComponentOf secondComponentOf model result |
	firstCategory := self createClass: 'FirstCategory' withStereotype: OntoUMLCategory.
	secondCategory := self createClass: 'SecondCategory' withStereotype: OntoUMLCategory.
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	firstGeneralization := self createGeneralizationFor: firstCategory withSpecific: firstKind.
	secondGeneralization := self createGeneralizationFor: secondCategory withSpecific: secondKind.
	firstComponentOf := self createAssociationFrom: firstCategory to: part with: OntoUMLComponentOf new.
	secondComponentOf := self createAssociationFrom: secondCategory to: part with: OntoUMLComponentOf new.
	model := {
		         firstCategory.
		         secondCategory.
		         firstKind.
		         secondKind.
		         part.
		         firstGeneralization.
		         secondGeneralization.
		         firstComponentOf.
		         secondComponentOf }.
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: part withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testVerifiedStereotypes [
	super testVerifiedStereotypes.
]

{ #category : 'tests' }
PartOverAntipatternVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
