"
I represent tests for RelatorMediationDependencyVerification.
"
Class {
	#name : 'OPOntoUMLRelatorMediationDependencyRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLRelatorMediationDependencyRuleTest >> getTestedClass [
	^ OPOntoUMLRelatorMediationDependencyRule.
]

{ #category : 'constants' }
OPOntoUMLRelatorMediationDependencyRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testGetMultiplicityFor [

	| kind relator mediation |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	relator := OPUMLClass new applyStereotype: OntoUMLRelator new.
	mediation := self createAssociationFrom: kind to: relator.
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: mediation for: relator) equals: 1.
	mediation memberEnds first lowerValue value: 0.
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: mediation for: relator) equals: 0
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testInvalidModel [

	| relator association kind model result message |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	relator := OPUMLClass new.
	relator applyStereotype: OntoUMLRelator new.
	association := self createAssociationFrom: relator to: kind.
	association applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         relator.
		         association }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRelatorMediationDependencyRule.
	self
		assert: message messageText
		equals: 'OntoUMLRelator has to have total multiplicity on the other side of mediations equal or greater than 2.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/relator/index.html'
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testInvalidModelWithoutAnyMediation [

	| relator model result message |
	relator := self createClass: 'Enrollment' withStereotype: OntoUMLRelator.
	model := { relator }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLRelatorMediationDependencyRule validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRelatorMediationDependencyRule.
	self assert: message messageText equals: 'OntoUMLRelator has to be part of at least one mediation.'
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testSelfMediationComputesLowerBoundWithoutCrashing [

	| relator selfMediation model invalidMessages validMessages |
	relator := self createClass: 'Contract' withStereotype: OntoUMLRelator.
	selfMediation := self createAssociationFrom: relator to: relator.
	selfMediation applyStereotype: OntoUMLMediation new.
	model := {
		         relator.
		         selfMediation }.

	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: selfMediation for: relator) equals: 1.
	invalidMessages := self getTestedClass validate: relator inModel: model.
	self assert: invalidMessages size equals: 1.
	self assert: invalidMessages anyOne class identicalTo: OPValidationError.

	selfMediation memberEnds second lowerValue value: 2.
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: selfMediation for: relator) equals: 2.
	validMessages := self getTestedClass validate: relator inModel: model.
	self assertEmpty: validMessages
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testValidModel [

	| relator association kind secondAssociation secondKind model result |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	secondKind := OPUMLClass new.
	secondKind applyStereotype: OntoUMLKind new.
	relator := OPUMLClass new.
	relator applyStereotype: OntoUMLRelator new.
	association := self createAssociationFrom: relator to: kind.
	association applyStereotype: OntoUMLMediation new.
	secondAssociation := self createAssociationFrom: relator to: secondKind.
	secondAssociation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         secondKind.
		         relator.
		         association.
		         secondAssociation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLRelatorMediationDependencyRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
