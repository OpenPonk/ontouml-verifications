"
I represent tests for HomoFuncAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLHomoFuncAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLHomoFuncAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLHomoFuncAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLHomoFuncAntipatternRuleTest >> getVerifiedClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLHomoFuncAntipatternRuleTest >> getVerifiedStereotypes [
	^ { OntoUMLComponentOf. }.
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testAssociationWholeIsNotFunctionalComplexAndDoesNotCrash [

	| firstKind secondKind material componentOf model |
	firstKind := self createClass: 'FirstKind' withStereotype: OntoUMLKind.
	secondKind := self createClass: 'SecondKind' withStereotype: OntoUMLKind.
	material := self createAssociationFrom: firstKind to: secondKind with: OntoUMLMaterial new.
	componentOf := self createAssociationFrom: material to: firstKind with: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	model := {
		         firstKind.
		         secondKind.
		         material.
		         componentOf }.
	self
		deny: (self getTestedClass new isFunctionalComplex: material in: model)
		description: 'Association must not be recognized as a functional complex'.
	self assertEmpty: (self getTestedClass validate: componentOf inModel: model)
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testGetSortalDescendantsForFrom [

	| ancestor kindA kindB mixin roleMixin model |
	ancestor := self createClass: 'ancestor' withStereotype: OntoUMLMixin.
	kindA := self createClass: 'kindA' withStereotype: OntoUMLKind.
	kindB := self createClass: 'kindB' withStereotype: OntoUMLKind.
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	roleMixin := self createClass: 'roleMixin' withStereotype: OntoUMLRoleMixin.
	model := {
		         ancestor.
		         kindA.
		         kindB.
		         mixin.
		         roleMixin.
		         (self createGeneralizationFor: ancestor withSpecific: kindA).
		         (self createGeneralizationFor: ancestor withSpecific: mixin).
		         (self createGeneralizationFor: mixin withSpecific: roleMixin).
		         (self createGeneralizationFor: mixin withSpecific: kindB) }.
	self assertCollection: (self getTestedClass new sortalDescendantsOf: ancestor in: model) hasSameElements: {
			kindA.
			kindB }
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testHasKindAsAncestor [

	| kindA subkindA roleA roleMixin roleB testedClassInstance |
	kindA := self createClass: 'kindA' withStereotype: OntoUMLKind.
	subkindA := self createClass: 'subkindA' withStereotype: OntoUMLSubKind.
	roleA := self createClass: 'roleA' withStereotype: OntoUMLRole.
	roleMixin := self createClass: 'roleMixin' withStereotype: OntoUMLRoleMixin.
	roleB := self createClass: 'roleB' withStereotype: OntoUMLRole.
	self createGeneralizationFor: kindA withSpecific: subkindA.
	self createGeneralizationFor: subkindA withSpecific: roleA.
	self createGeneralizationFor: roleMixin withSpecific: roleB.
	testedClassInstance := self getTestedClass new.
	self
		assert: (testedClassInstance hasKindAsAncestor: roleA)
		description: 'Role specializing subkind under kind must have kind as ancestor'.
	self
		deny: (testedClassInstance hasKindAsAncestor: roleB)
		description: 'Role specializing only roleMixin must not have kind as ancestor'
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testInvalidModel [

	| whole funcComplex part generalization componentOf model result message |
	whole := self createClass: 'whole' withStereotype: OntoUMLKind.
	funcComplex := self createClass: 'funcComplex' withStereotype: OntoUMLSubKind.
	part := self createClass: 'part' withStereotype: OntoUMLKind.
	generalization := self createGeneralizationFor: whole withSpecific: funcComplex.
	componentOf := self createAssociationFrom: funcComplex to: part.
	componentOf applyStereotype: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	componentOf memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 8).
	self assert: componentOf memberEnds second lower equals: 2.
	model := {
		         whole.
		         funcComplex.
		         part.
		         generalization.
		         componentOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: componentOf inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: funcComplex.
	self assert: message rule class identicalTo: OPOntoUMLHomoFuncAntipatternRule.
	self assert: message messageText equals: 'Functional complex funcComplex is composed from single unique type of part.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/HomoFunc/index.html'
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testIsFunctionalComplexIn [

	| kind mixin subkind roleMixin role model collective testedClassInstance |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	subkind := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	roleMixin := self createClass: 'roleMixin' withStereotype: OntoUMLRoleMixin.
	collective := self createClass: 'collective' withStereotype: OntoUMLCollective.
	model := {
		         kind.
		         mixin.
		         subkind.
		         roleMixin.
		         role.
		         collective.
		         (self createGeneralizationFor: mixin withSpecific: kind).
		         (self createGeneralizationFor: mixin withSpecific: roleMixin).
		         (self createGeneralizationFor: roleMixin withSpecific: role).
		         (self createGeneralizationFor: kind withSpecific: role).
		         (self createGeneralizationFor: kind withSpecific: subkind) }.
	testedClassInstance := self getTestedClass new.
	self
		assert: (testedClassInstance isFunctionalComplex: kind in: model)
		description: 'Kind must be recognized as functional complex'.
	self
		assert: (testedClassInstance isFunctionalComplex: mixin in: model)
		description: 'Mixin with functional complex descendants must be recognized as functional complex'.
	self
		assert: (testedClassInstance isFunctionalComplex: subkind in: model)
		description: 'SubKind specializing kind must be recognized as functional complex'.
	self
		assert: (testedClassInstance isFunctionalComplex: roleMixin in: model)
		description: 'RoleMixin with functional complex descendant must be recognized as functional complex'.
	self
		deny: (testedClassInstance isFunctionalComplex: collective in: model)
		description: 'Collective must not be recognized as functional complex'
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testNonSortalGeneralizationCycleTerminatesAndResolvesSortalDescendants [

	| cycleModel mixA mixB part componentOf rule results kindChild cycleWithKindModel componentOfWithKind |
	rule := self getTestedClass new.
	cycleModel := OntoUMLPlugin new newModel.
	mixA := self createClass: 'MixA' withStereotype: OntoUMLMixin.
	mixB := self createClass: 'MixB' withStereotype: OntoUMLMixin.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	self createGeneralizationFor: mixB withSpecific: mixA.
	self createGeneralizationFor: mixA withSpecific: mixB.
	componentOf := self createAssociationFrom: mixA to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	cycleModel packagedElements addAll: {
			mixA.
			mixB.
			part.
			componentOf }.

	self
		deny: (rule isFunctionalComplex: mixA in: cycleModel packagedElements)
		description: 'Non-sortal generalization cycle without sortal descendants must not recurse infinitely or match'.
	results := OPOntoUMLValidator forAntipatterns validate: cycleModel.
	self assertEmpty: (results messages select: [ :eachMessage | eachMessage rule class = self getTestedClass ]).

	cycleWithKindModel := OntoUMLPlugin new newModel.
	mixA := self createClass: 'MixA' withStereotype: OntoUMLMixin.
	mixB := self createClass: 'MixB' withStereotype: OntoUMLMixin.
	kindChild := self createClass: 'WholeKind' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	self createGeneralizationFor: mixB withSpecific: mixA.
	self createGeneralizationFor: mixA withSpecific: mixB.
	self createGeneralizationFor: mixB withSpecific: kindChild.
	componentOfWithKind := self createAssociationFrom: mixA to: part with: OntoUMLComponentOf new.
	componentOfWithKind memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	cycleWithKindModel packagedElements addAll: {
			mixA.
			mixB.
			kindChild.
			part.
			componentOfWithKind }.

	self
		assert: (rule isFunctionalComplex: mixA in: cycleWithKindModel packagedElements)
		description: 'Non-sortal cycle with functional complex sortal descendant must terminate and match'.
	results := OPOntoUMLValidator forAntipatterns validate: cycleWithKindModel.
	self assert: (results messages count: [ :eachMessage | eachMessage rule class = self getTestedClass ]) equals: 1
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testUnnamedKindWholeDoesNotCrash [

	| unnamedKind part componentOf model messages |
	unnamedKind := OPUMLClass new
		               applyStereotype: OntoUMLKind new;
		               yourself.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	componentOf := self createAssociationFrom: unnamedKind to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	model := {
		         unnamedKind.
		         part.
		         componentOf }.
	messages := self getTestedClass validate: componentOf inModel: model.
	self assert: messages size equals: 1.
	self assert: messages first class identicalTo: OPValidationWarning.
	self assert: messages first objectReference identicalTo: unnamedKind.
	self assert: messages first messageText equals: 'Functional complex is composed from single unique type of part.'
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testUnstereotypedChildlessNonSortalAndMomentsAreNotFunctionalComplexes [

	| rule part unstereotyped childlessMixin childlessCategory relator mode quality candidates |
	rule := self getTestedClass new.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	unstereotyped := OPUMLClass new
		                 name: 'PlainClass';
		                 yourself.
	childlessMixin := self createClass: 'EmptyMixin' withStereotype: OntoUMLMixin.
	childlessCategory := self createClass: 'EmptyCategory' withStereotype: OntoUMLCategory.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	mode := self createClass: 'Mode' withStereotype: OntoUMLMode.
	quality := self createClass: 'Quality' withStereotype: OntoUMLQuality.
	candidates := {
		              unstereotyped.
		              childlessMixin.
		              childlessCategory.
		              relator.
		              mode.
		              quality }.

	candidates do: [ :eachCandidate |
			| componentOf model |
			componentOf := self createAssociationFrom: eachCandidate to: part with: OntoUMLComponentOf new.
			componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
			model := {
				         eachCandidate.
				         part.
				         componentOf }.
			self
				deny: (rule isFunctionalComplex: eachCandidate in: model)
				description: eachCandidate name , ' must not be recognized as a functional complex'.
			self assertEmpty: (self getTestedClass validate: componentOf inModel: model) ]
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testValidModel [

	| whole funcComplex partA partB generalization componentOfA componentOfB model result |
	whole := self createClass: 'whole' withStereotype: OntoUMLKind.
	funcComplex := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	partA := self createClass: 'partA' withStereotype: OntoUMLKind.
	partB := self createClass: 'partB' withStereotype: OntoUMLKind.
	generalization := self createGeneralizationFor: whole withSpecific: funcComplex.
	componentOfA := self createAssociationFrom: funcComplex to: partA.
	componentOfA applyStereotype: OntoUMLComponentOf new.
	componentOfA memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	componentOfA memberEnds second upperValue: (OPUMLLiteralUnlimitedNatural new value: 8).
	componentOfB := self createAssociationFrom: funcComplex to: partB.
	componentOfB applyStereotype: OntoUMLComponentOf new.
	model := {
		         whole.
		         funcComplex.
		         partA.
		         partB.
		         generalization.
		         componentOfA.
		         componentOfB }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: componentOfA inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testValidModelForNonFunctionalComplexWhole [

	| collective part componentOf model result |
	collective := self createClass: 'Collective' withStereotype: OntoUMLCollective.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	componentOf := self createAssociationFrom: collective to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 2).
	model := {
		         collective.
		         part.
		         componentOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: componentOf inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testValidModelWithLowerBoundLessThanTwo [

	| whole part componentOf model result |
	whole := self createClass: 'Whole' withStereotype: OntoUMLKind.
	part := self createClass: 'Part' withStereotype: OntoUMLKind.
	componentOf := self createAssociationFrom: whole to: part with: OntoUMLComponentOf new.
	componentOf memberEnds second lowerValue: (OPUMLLiteralInteger new value: 1).
	model := {
		         whole.
		         part.
		         componentOf }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: componentOf inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLHomoFuncAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
