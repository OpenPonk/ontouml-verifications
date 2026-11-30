"
I represent tests for RepRelAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLRepRelAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLRepRelAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLRepRelAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLRepRelAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testGetMediationsForFromModel [
	| kind secondKind relator firstMediation secondMediation model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	secondKind := self
		createClass: 'secondKind'
		withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstMediation := self createAssociationFrom: kind to: relator.
	firstMediation applyStereotype: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: secondKind to: relator.
	secondMediation applyStereotype: OntoUMLMediation new.
	model := {kind.
	secondKind.
	relator.
	firstMediation.
	secondMediation}.
	result := self getTestedClass new
		getMediationsFor: {kind}
		fromModel: model.
	self
		assertCollection: result asArray
		hasSameElements: {firstMediation}
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testGetUpperBoundMultiplicityOfFor [
	| kind relator mediation |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	mediation := self createAssociationFrom: kind to: relator.
	mediation applyStereotype: OntoUMLMediation new.	
	mediation memberEnds first upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	mediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: mediation for: { kind. }) equals: Float infinity.
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: mediation for: { relator. }) equals: 2.
	mediation memberEnds first upperValue: (OPUMLLiteralUnlimitedNatural new value: 'test').
	self assert: (self getTestedClass new getUpperBoundMultiplicityOf: mediation for: { kind. }) equals: 0.
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testInvalidModel [

	| kind firstRole secondRole relator firstMediation secondMediation firstGeneralization secondGeneralization model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstRole := self createClass: 'firstRole' withStereotype: OntoUMLRole.
	secondRole := self createClass: 'secondRole' withStereotype: OntoUMLRole.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstRole.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondRole.
	firstMediation := self createAssociationFrom: firstRole to: relator.
	firstMediation applyStereotype: OntoUMLMediation new.
	firstMediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 2).
	secondMediation := self createAssociationFrom: secondRole to: relator.
	secondMediation applyStereotype: OntoUMLMediation new.
	secondMediation memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: '*').
	model := {
		         kind.
		         firstRole.
		         secondRole.
		         relator.
		         firstMediation.
		         secondMediation.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: relator.
	self assert: message rule class identicalTo: OPOntoUMLRepRelAntipatternRule.
	self assert: message messageText equals: 'OntoUMLRelator may exist in two identical instances.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RepRel/index.html'
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testValidModel [

	| kind firstRole secondRole relator firstMediation secondMediation firstGeneralization secondGeneralization model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	firstRole := self createClass: 'firstRole' withStereotype: OntoUMLRole.
	secondRole := self createClass: 'secondRole' withStereotype: OntoUMLRole.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: firstRole.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: secondRole.
	firstMediation := self createAssociationFrom: firstRole to: relator.
	firstMediation applyStereotype: OntoUMLMediation new.
	secondMediation := self createAssociationFrom: secondRole to: relator.
	secondMediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         firstRole.
		         secondRole.
		         relator.
		         firstMediation.
		         secondMediation.
		         firstGeneralization.
		         secondGeneralization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testValidModelWithNoMediations [

	| relator model result |
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	model := { relator }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: relator inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLRepRelAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
