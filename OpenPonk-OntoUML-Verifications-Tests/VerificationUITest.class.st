"
Tests diagram element highlighting, highlight removal, and results inspector launching provided by VerificationUI.
"
Class {
	#name : 'VerificationUITest',
	#superclass : 'TestCase',
	#instVars : [
		'umlPackage',
		'firstClass',
		'secondClass',
		'diagramController',
		'firstController',
		'secondController',
		'windowsBefore'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Tests-UI',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'UI'
}

{ #category : 'running' }
VerificationUITest >> setUp [

	| project projectController diagram |
	super setUp.
	windowsBefore := (self currentWorld submorphs select: [ :eachMorph | eachMorph isSystemWindow ]) asIdentitySet.
	umlPackage := OPUMLPackage new
		              name: 'TestPackage';
		              yourself.
	firstClass := OPUMLClass new
		              name: 'Person';
		              yourself.
	firstClass applyStereotype: OntoUMLKind new.
	secondClass := OPUMLClass new
		               name: 'Organization';
		               yourself.
	secondClass applyStereotype: OntoUMLKind new.
	umlPackage packagedElements
		add: firstClass;
		add: secondClass.
	project := OPProject named: 'VerificationUITestProject'.
	project addModel: umlPackage.
	projectController := OPProjectController forProject: project.
	diagram := OPOpenPonkDiagram new
		           modelElement: umlPackage;
		           yourself.
	diagramController := OPUmlPackageDiagramController new.
	diagramController projectController: projectController.
	diagramController model: umlPackage.
	diagramController diagramElement: diagram.
	diagramController canvasPresenter: OPHeadlessCanvasPresenter new.
	firstController := diagramController showWithoutDependentInDiagramModel: firstClass.
	secondController := diagramController showWithoutDependentInDiagramModel: secondClass
]

{ #category : 'running' }
VerificationUITest >> tearDown [

	windowsBefore ifNotNil: [
			self currentWorld submorphs
				select: [ :eachMorph | eachMorph isSystemWindow and: [ (windowsBefore includes: eachMorph) not ] ]
				thenDo: [ :eachWindow | eachWindow delete ] ].
	diagramController ifNotNil: [ diagramController removeAllControllers ].
	firstController := nil.
	secondController := nil.
	diagramController := nil.
	umlPackage := nil.
	firstClass := nil.
	secondClass := nil.
	windowsBefore := nil.
	super tearDown
]

{ #category : 'tests' }
VerificationUITest >> testChangeElementColorToUsing [

	| unboundClass unboundController |
	VerificationUI changeElementColorTo: Color blue using: firstController.
	self assert: firstController diagramElement strokeColor equals: Color blue.
	VerificationUI changeElementColorTo: Color yellow using: Object new.
	self assert: firstController diagramElement strokeColor equals: Color blue.
	unboundClass := OPUMLClass new
		                name: 'Unbound';
		                yourself.
	umlPackage packagedElements add: unboundClass.
	unboundController := OPUmlClassController new.
	unboundController diagramController: diagramController.
	unboundController model: unboundClass.
	VerificationUI changeElementColorTo: Color yellow using: unboundController.
	self assert: firstController diagramElement strokeColor equals: Color blue
]

{ #category : 'tests' }
VerificationUITest >> testRemoveHighlightsFromElementsIn [

	firstController diagramElement strokeColor: Color red.
	secondController diagramElement strokeColor: Color orange.
	VerificationUI removeHighlightsFromElementsIn: diagramController.
	self assert: firstController diagramElement strokeColor equals: Color black.
	self assert: secondController diagramElement strokeColor equals: Color black
]

{ #category : 'tests' }
VerificationUITest >> testUpdateVerifiedElementStyleUsing [

	| results noteController unboundClass unboundController |
	results := VerificationResults new.
	results addResult:
		(VerificationMessageError createFor: firstClass withVerification: AllowedSubtypesVerification withText: 'Error on first').
	results addResult:
		(VerificationMessageWarning createFor: firstClass withVerification: AllowedSubtypesVerification withText: 'Warning on first').
	results addResult:
		(VerificationMessageWarning createFor: secondClass withVerification: AllowedSubtypesVerification withText: 'Warning on second').
	VerificationUI updateVerifiedElementStyle: results using: firstController.
	VerificationUI updateVerifiedElementStyle: results using: secondController.
	self assert: firstController diagramElement strokeColor equals: Color red.
	self assert: secondController diagramElement strokeColor equals: Color orange.
	VerificationUI updateVerifiedElementStyle: VerificationResults new using: firstController.
	self assert: firstController diagramElement strokeColor equals: Color black.
	noteController := OPNoteController new
		                  diagramController: diagramController;
		                  model: OPNote new;
		                  yourself.
	VerificationUI updateVerifiedElementStyle: results using: noteController.
	unboundClass := OPUMLClass new
		                name: 'Unbound';
		                yourself.
	umlPackage packagedElements add: unboundClass.
	unboundController := OPUmlClassController new.
	unboundController diagramController: diagramController.
	unboundController model: unboundClass.
	VerificationUI updateVerifiedElementStyle: results using: unboundController.
	self assert: firstController diagramElement strokeColor equals: Color black
]

{ #category : 'tests' }
VerificationUITest >> testUpdateVerifiedElementsUsing [

	| results newWindows |
	results := VerificationResults new.
	results addResult:
		(VerificationMessageError createFor: firstClass withVerification: AllowedSubtypesVerification withText: 'Error on first').
	VerificationUI updateVerifiedElements: results using: diagramController.
	self assert: firstController diagramElement strokeColor equals: Color red.
	self assert: secondController diagramElement strokeColor equals: Color black.
	newWindows := self currentWorld submorphs select: [ :eachMorph |
		              eachMorph isSystemWindow and: [ (windowsBefore includes: eachMorph) not ] ].
	self denyEmpty: newWindows
]
