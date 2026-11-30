"
Tests relational dependency verification rules for role classes.
"
Class {
	#name : 'OPOntoUMLRelationDependencyRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLRelationDependencyRuleTest >> getTestedClass [
	^ OPOntoUMLRelationDependencyRule.
]

{ #category : 'constants' }
OPOntoUMLRelationDependencyRuleTest >> getVerifiedStereotypes [
	^{ OntoUMLRole.}.
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testFulfillsRelationalDependency [

	| kind role mediation |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	role := OPUMLClass new applyStereotype: OntoUMLRole new.
	mediation := self createAssociationFrom: kind to: role.
	self
		assert: (self getTestedClass new fulfillsRelationalDependency: mediation)
		description: 'Mediation with lower bounds >= 1 on both ends must fulfill relational dependency'.
	mediation memberEnds first lowerValue value: 0.
	self
		deny: (self getTestedClass new fulfillsRelationalDependency: mediation)
		description: 'Mediation with lower bound 0 on one end must not fulfill relational dependency'
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testFulfillsRelationalDependencyTargetZeroLowerBound [

	| kind role mediation |
	kind := self createClass: 'Person' withStereotype: OntoUMLKind.
	role := self createClass: 'Student' withStereotype: OntoUMLRole.
	mediation := self createAssociationFrom: kind to: role.
	mediation memberEnds second lowerValue value: 0.
	self
		deny: (OPOntoUMLRelationDependencyRule new fulfillsRelationalDependency: mediation)
		description: 'Relation with lower bound 0 on target end must not fulfill relational dependency'
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testInvalidModel [

	| role model result message |
	role := OPUMLClass new.
	role applyStereotype: OntoUMLRole new.
	model := { role }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: role.
	self assert: message rule class identicalTo: OPOntoUMLRelationDependencyRule.
	self
		assert: message messageText
		equals:
		'OntoUMLRole has to have at least one association stereotyped as mediation, material, componentOf, memberOf or subCollectionOf, with multiplicities on both ends >= 1.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/role/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testValidModel [

	| relator association role model result |
	role := OPUMLClass new.
	role applyStereotype: OntoUMLRole new.
	relator := OPUMLClass new.
	relator applyStereotype: OntoUMLRelator new.
	association := self createAssociationFrom: relator to: role.
	association applyStereotype: OntoUMLMediation new.
	model := {
		         role.
		         relator.
		         association }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testValidModelInheritingRelationFromParentRoleMixinAndCycleSafety [

	| roleMixin childRole cycleRoleA cycleRoleB targetKind material genToMixin genCycle1 genCycle2 model |
	roleMixin := self createClass: 'Customer' withStereotype: OntoUMLRoleMixin.
	childRole := self createClass: 'PersonalCustomer' withStereotype: OntoUMLRole.
	cycleRoleA := self createClass: 'CycleRoleA' withStereotype: OntoUMLRole.
	cycleRoleB := self createClass: 'CycleRoleB' withStereotype: OntoUMLRole.
	targetKind := self createClass: 'Company' withStereotype: OntoUMLKind.
	genToMixin := self createGeneralizationFor: roleMixin withSpecific: childRole.
	genCycle1 := self createGeneralizationFor: cycleRoleB withSpecific: cycleRoleA.
	genCycle2 := self createGeneralizationFor: cycleRoleA withSpecific: cycleRoleB.
	material := self createAssociationFrom: roleMixin to: targetKind with: OntoUMLMaterial new.
	model := {
		         roleMixin.
		         childRole.
		         cycleRoleA.
		         cycleRoleB.
		         targetKind.
		         genToMixin.
		         genCycle1.
		         genCycle2.
		         material }.
	self assertEmpty: (OPOntoUMLRelationDependencyRule validate: childRole inModel: model).
	self assert: (OPOntoUMLRelationDependencyRule validate: cycleRoleA inModel: model) size equals: 1
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLRelationDependencyRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
