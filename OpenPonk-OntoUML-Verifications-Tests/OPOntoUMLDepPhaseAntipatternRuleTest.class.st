"
Verifies detection rules and diagnostic reporting for the OntoUML DepPhase antipattern.
"
Class {
	#name : 'OPOntoUMLDepPhaseAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLDepPhaseAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLDepPhaseAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLDepPhaseAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLDepPhaseAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLMediation. }.
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testInvalidModel [

	| kind phase relator generalization mediation model result message |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'phase' withStereotype: OntoUMLPhase.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	generalization := self createGeneralizationFor: kind withSpecific: phase.
	mediation := self createAssociationFrom: phase to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         phase.
		         relator.
		         generalization.
		         mediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mediation inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: phase.
	self assert: message rule class identicalTo: OPOntoUMLDepPhaseAntipatternRule.
	self assert: message messageText equals: 'Phase phase is part of Mediation association.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/DepPhase/index.html'
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testInvalidModelWithPhaseAsTarget [

	| kind phase relator generalization mediation model result message |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	phase := self createClass: 'Phase' withStereotype: OntoUMLPhase.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	generalization := self createGeneralizationFor: kind withSpecific: phase.
	mediation := self createAssociationFrom: relator to: phase with: OntoUMLMediation new.
	model := {
		         kind.
		         phase.
		         relator.
		         generalization.
		         mediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mediation inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: phase.
	self assert: message messageText equals: 'Phase Phase is part of Mediation association.'
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testValidModel [

	| kind role relator generalization mediation model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	relator := self createClass: 'relator' withStereotype: OntoUMLRelator.
	generalization := self createGeneralizationFor: kind withSpecific: role.
	mediation := self createAssociationFrom: kind to: relator.
	mediation applyStereotype: OntoUMLMediation new.
	model := {
		         kind.
		         role.
		         relator.
		         generalization.
		         mediation }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: mediation inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLDepPhaseAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
