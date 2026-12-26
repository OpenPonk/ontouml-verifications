"
I represent tests for PartOverAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLPartOverAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> getInvalidModel [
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
OPOntoUMLPartOverAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLPartOverAntipatternRule.
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> getValidModel [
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
OPOntoUMLPartOverAntipatternRuleTest >> getVerifiedStereotypes [

	^ {
		  OntoUMLKind.
		  OntoUMLCollective.
		  OntoUMLQuantity.
		  OntoUMLSubKind.
		  OntoUMLPhase.
		  OntoUMLRole.
		  OntoUMLRoleMixin.
		  OntoUMLPhaseMixin.
		  OntoUMLCategory.
		  OntoUMLMixin }
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testCanValidatePhaseMixin [

	| phaseMixin |
	phaseMixin := self createClass: 'EligiblePart' withStereotype: OntoUMLPhaseMixin.
	self assert: (self getTestedClass canValidate: phaseMixin) description: 'PartOver rule must validate PhaseMixin parts'
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testCheckForOverlap [

	| model part mediatedEnds testedClassInstance |
	testedClassInstance := self getTestedClass new.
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
OPOntoUMLPartOverAntipatternRuleTest >> testCheckUpperMultiplicityFor [

	| model part mediatedEnds testedClassInstance |
	testedClassInstance := self getTestedClass new.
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
OPOntoUMLPartOverAntipatternRuleTest >> testCheckUpperMultiplicityWithUnlimitedBound [

	| whole part componentOf |
	whole := self createClass: 'Whole' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	componentOf := self createAssociationFrom: whole to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	self
		assert: (self getTestedClass new checkUpperMultiplicityFor: { componentOf })
		description: 'Part-whole association with unlimited * upper bound must satisfy multiplicity check'
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testGetPartWholeAssociationsForFrom [

	| wholeA wholeB partA partB association partWholeAssociationA partWholeAssociationB model testedClassInstance |
	testedClassInstance := self getTestedClass new.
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
OPOntoUMLPartOverAntipatternRuleTest >> testInvalidModel [

	| part model result message |
	model := self getInvalidModel.
	part := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: part inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: part.
	self assert: message rule class identicalTo: OPOntoUMLPartOverAntipatternRule.
	self assert: message messageText equals: 'part is part of multiple wholes that have possible overlap.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/PartOver/index.html'
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testInvalidModelForOverlappingMixinWholes [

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
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: part inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message objectReference identicalTo: part.
	self assert: message rule class identicalTo: OPOntoUMLPartOverAntipatternRule
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testValidModel [

	| part model result |
	model := self getValidModel.
	part := model first.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: part inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testValidModelForDisjointMixinWholes [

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
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: part inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLPartOverAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
