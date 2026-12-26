"
I represent tests for WholeOverAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLWholeOverAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> getTestModelForMethods [
	| commonAncestor testedObject1 testedObject2 child1 commonChild testedObject3 association1 association2 association3 |
	commonAncestor := self createClass: 'commonAncestor' withStereotype: OntoUMLKind.
	testedObject1 := self createClass: 'testedObject1' withStereotype: OntoUMLSubKind.
	testedObject2 := self createClass: 'testedObject2' withStereotype: OntoUMLSubKind.
	child1 := self createClass: 'child1' withStereotype: OntoUMLSubKind.
	commonChild := self createClass: 'commonChild' withStereotype: OntoUMLRole.
	testedObject3 := self createClass: 'testedObject3' withStereotype: OntoUMLRoleMixin.
	association1 := self createAssociationFrom: commonAncestor to: testedObject1 with: OntoUMLMemberOf new.
	association1 memberEnds second upperValue value: '*'.
	association2 := self createAssociationFrom: commonAncestor to: testedObject2 with: OntoUMLMemberOf new.
	association2 memberEnds second lowerValue value: 2.
	association3 := self createAssociationFrom: commonAncestor to: testedObject3 with: OntoUMLMemberOf new.
	^ { commonAncestor. testedObject1. testedObject2. child1. commonChild.
		testedObject3. association1. association2. association3.
		self createGeneralizationFor: commonAncestor withSpecific: testedObject1.
		self createGeneralizationFor: commonAncestor withSpecific: testedObject2.
		self createGeneralizationFor: testedObject1 withSpecific: child1.
		self createGeneralizationFor: testedObject2 withSpecific: commonChild.
		self createGeneralizationFor: testedObject3 withSpecific: commonChild.				
		 }.
]

{ #category : 'constants' }
OPOntoUMLWholeOverAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLWholeOverAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLWholeOverAntipatternRuleTest >> getVerifiedStereotypes [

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
OPOntoUMLWholeOverAntipatternRuleTest >> testCanValidatePhaseMixin [

	| phaseMixin |
	phaseMixin := self createClass: 'EligibleWhole' withStereotype: OntoUMLPhaseMixin.
	self assert: (self getTestedClass canValidate: phaseMixin) description: 'WholeOver rule must validate PhaseMixin wholes'
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testCheckForOverlapInModel [

	| model testedAssociationEnds overlapingSet1 overlapingSet2 nonOverlapingSet |
	model := self getTestModelForMethods.
	testedAssociationEnds := model
		                         select: [ :object | object isKindOf: OPUMLAssociation ]
		                         thenCollect: [ :association | association memberEnds second ].
	overlapingSet1 := testedAssociationEnds reject: [ :end | end type name = 'testedObject3' ].
	overlapingSet2 := testedAssociationEnds reject: [ :end | end type name = 'testedObject1' ].
	nonOverlapingSet := testedAssociationEnds reject: [ :end | end type name = 'testedObject2' ].
	self
		assert: (self getTestedClass new checkForOverlap: overlapingSet1 inModel: model)
		description: 'testedObject1 and testedObject2 share common ancestor overlap'.
	self
		assert: (self getTestedClass new checkForOverlap: overlapingSet2 inModel: model)
		description: 'testedObject2 and testedObject3 share commonChild overlap'.
	self
		deny: (self getTestedClass new checkForOverlap: nonOverlapingSet inModel: model)
		description: 'testedObject1 and testedObject3 must not overlap'
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testCheckUpperMultiplicityFor [

	| model testedAssociationEnds highUpperEndSet1 highUpperEndSet2 okUpperEndSet |
	model := self getTestModelForMethods.
	testedAssociationEnds := model
		                         select: [ :object | object isKindOf: OPUMLAssociation ]
		                         thenCollect: [ :association | association memberEnds second ].
	highUpperEndSet1 := testedAssociationEnds select: [ :end | end type name = 'testedObject1' ].
	highUpperEndSet2 := testedAssociationEnds reject: [ :end | end type name = 'testedObject1' ].
	okUpperEndSet := testedAssociationEnds select: [ :end | end type name = 'testedObject3' ].
	self
		assert: (self getTestedClass new checkUpperMultiplicityFor: highUpperEndSet1)
		description: 'Set containing unlimited * upper bound must trigger check'.
	self
		assert: (self getTestedClass new checkUpperMultiplicityFor: highUpperEndSet2)
		description: 'Set with sum of upper bounds >= 2 must trigger check'.
	self
		deny: (self getTestedClass new checkUpperMultiplicityFor: okUpperEndSet)
		description: 'Single end with upper bound 1 must not trigger check'
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testGetPartEndsForFrom [

	| model whole result |
	model := self getTestModelForMethods.
	whole := model detect: [ :object | (object isKindOf: OPUMLClass) and: [ object name = 'commonAncestor' ] ].
	result := model
		          select: [ :object |
				          (object isKindOf: OPUMLAssociation) and: [
					          { 'testedObject1'. 'testedObject2'. 'testedObject3' } includes: object memberEnds second type name ] ]
		          thenCollect: [ :association | association memberEnds second ].
	self assertCollection: (self getTestedClass new getPartEndsFor: whole from: model) hasSameElements: result
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testInvalidModel [

	| whole partA partB child generalizationA generalizationB componentOfA componentOfB model result message |
	whole := self createClass: 'whole' withStereotype: OntoUMLKind.
	child := self createClass: 'child' withStereotype: OntoUMLKind.
	partA := self createClass: 'partA' withStereotype: OntoUMLCategory.
	partB := self createClass: 'partB' withStereotype: OntoUMLCategory.
	componentOfA := self createAssociationFrom: whole to: partA.
	componentOfA applyStereotype: OntoUMLComponentOf new.
	componentOfB := self createAssociationFrom: whole to: partB.
	componentOfB applyStereotype: OntoUMLComponentOf new.
	generalizationA := self createGeneralizationFor: partA withSpecific: child.
	generalizationB := self createGeneralizationFor: partB withSpecific: child.
	model := {
		         whole.
		         partA.
		         partB.
		         child.
		         generalizationA.
		         generalizationB.
		         componentOfA.
		         componentOfB }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: whole inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: whole.
	self assert: message rule class identicalTo: OPOntoUMLWholeOverAntipatternRule.
	self assert: message messageText equals: 'Whole whole has multiple parts with possible overlap.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/WholeOver/index.html'
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testValidModel [

	| whole partA partB componentOfA componentOfB model result |
	whole := self createClass: 'whole' withStereotype: OntoUMLKind.
	partA := self createClass: 'partA' withStereotype: OntoUMLCategory.
	partB := self createClass: 'partB' withStereotype: OntoUMLCategory.
	componentOfA := self createAssociationFrom: whole to: partA.
	componentOfA applyStereotype: OntoUMLComponentOf new.
	componentOfB := self createAssociationFrom: whole to: partB.
	componentOfB applyStereotype: OntoUMLComponentOf new.
	model := {
		         whole.
		         partA.
		         partB.
		         componentOfA.
		         componentOfB }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: whole inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLWholeOverAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
