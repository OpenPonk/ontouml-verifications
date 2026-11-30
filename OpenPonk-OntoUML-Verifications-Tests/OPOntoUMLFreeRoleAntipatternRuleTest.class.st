"
I represent tests for FreeRoleAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLFreeRoleAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLFreeRoleAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLFreeRoleAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLFreeRoleAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLRole. }.
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testFulfillsRelationalDependency [

	| kind relator mediation sourceEnd targetEnd testedClassInstance |
	testedClassInstance := self getTestedClass new.
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	mediation := self createAssociationFrom: kind to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	sourceEnd := mediation memberEnds first.
	targetEnd := mediation memberEnds second.
	sourceEnd lowerValue value: 1.
	targetEnd lowerValue value: 1.
	self
		assert: (testedClassInstance fulfillsRelationalDependency: mediation)
		description: '1..1 mediation ends must fulfill relational dependency'.
	sourceEnd lowerValue value: 2.
	targetEnd lowerValue value: 3.
	self
		assert: (testedClassInstance fulfillsRelationalDependency: mediation)
		description: '2..3 mediation ends must fulfill relational dependency'.
	sourceEnd lowerValue value: 0.
	targetEnd lowerValue value: 1.
	self
		deny: (testedClassInstance fulfillsRelationalDependency: mediation)
		description: '0..1 mediation ends must not fulfill relational dependency'.
	sourceEnd lowerValue value: 1.
	targetEnd lowerValue value: 0.
	self
		deny: (testedClassInstance fulfillsRelationalDependency: mediation)
		description: '1..0 mediation ends must not fulfill relational dependency'.
	sourceEnd lowerValue value: 0.
	self
		deny: (testedClassInstance fulfillsRelationalDependency: mediation)
		description: '0..0 mediation ends must not fulfill relational dependency'
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testInvalidModel [

	| kind parentRole childRole relator mediation firstGeneralization secondGeneralization model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	parentRole := self createClass: 'parentRole' withStereotype: OntoUMLRole.
	childRole := self createClass: 'childRole' withStereotype: OntoUMLRole.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: parentRole.
	secondGeneralization := self createGeneralizationFor: parentRole withSpecific: childRole.
	mediation := self createAssociationFrom: parentRole to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         parentRole.
		         childRole.
		         relator.
		         mediation.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: childRole inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: childRole.
	self assert: message rule class identicalTo: OPOntoUMLFreeRoleAntipatternRule.
	self assert: message messageText equals: 'Role childRole should be directly connected with at least one relation.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/FreeRole/index.html'
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testValidModel [

	| kind role relator mediation firstGeneralization model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: role.
	mediation := self createAssociationFrom: role to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         role.
		         relator.
		         mediation.
		         firstGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLFreeRoleAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
