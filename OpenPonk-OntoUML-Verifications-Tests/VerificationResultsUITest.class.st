"
Tests verification results inspector presentation, element color lookup, and highlight switching on OntoUML diagrams.
"
Class {
	#name : 'VerificationResultsUITest',
	#superclass : 'TestCase',
	#instVars : [
		'umlPackage',
		'firstClass',
		'secondClass',
		'hiddenClass',
		'diagramController',
		'firstController',
		'secondController',
		'resultsUI'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Tests-UI',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'UI'
}

{ #category : 'running' }
VerificationResultsUITest >> setUp [

	| project projectController diagram |
	super setUp.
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
	hiddenClass := OPUMLClass new
		               name: 'HiddenClass';
		               yourself.
	umlPackage packagedElements
		add: firstClass;
		add: secondClass;
		add: hiddenClass.
	project := OPProject named: 'VerificationResultsUITestProject'.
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
	secondController := diagramController showWithoutDependentInDiagramModel: secondClass.
	firstController diagramElement strokeColor: Color red.
	secondController diagramElement strokeColor: Color orange.
	resultsUI := VerificationResultsUI createUIFor: VerificationResults new withControllers: diagramController
]

{ #category : 'running' }
VerificationResultsUITest >> tearDown [

	diagramController ifNotNil: [ diagramController removeAllControllers ].
	resultsUI := nil.
	firstController := nil.
	secondController := nil.
	diagramController := nil.
	umlPackage := nil.
	firstClass := nil.
	secondClass := nil.
	hiddenClass := nil.
	super tearDown
]

{ #category : 'tests' }
VerificationResultsUITest >> testChangeElementColorToColor [

	resultsUI changeElementColor: firstClass toColor: Color blue.
	self assert: firstController diagramElement strokeColor equals: Color blue.
	resultsUI changeElementColor: hiddenClass toColor: Color yellow.
	self assert: firstController diagramElement strokeColor equals: Color blue
]

{ #category : 'tests' }
VerificationResultsUITest >> testCreateUIForWithControllers [

	| results createdUI |
	results := VerificationResults new.
	createdUI := VerificationResultsUI createUIFor: results withControllers: diagramController.
	self assert: createdUI verificationResults identicalTo: results.
	self assert: createdUI controller identicalTo: diagramController.
	self assertEmpty: createdUI highlighted
]

{ #category : 'tests' }
VerificationResultsUITest >> testGetElementColor [

	self assert: (resultsUI getElementColor: firstClass) equals: Color red.
	self assert: (resultsUI getElementColor: secondClass) equals: Color orange
]

{ #category : 'tests' }
VerificationResultsUITest >> testGetElementColorReturnsNilWhenDiagramElementHasNoStrokeColor [

	| unboundController unboundClass |
	unboundClass := OPUMLClass new
		                name: 'Unbound';
		                yourself.
	umlPackage packagedElements add: unboundClass.
	unboundController := OPUmlClassController new.
	unboundController diagramController: diagramController.
	unboundController model: unboundClass.
	diagramController controllers add: unboundController.
	self assert: (resultsUI getElementColor: unboundClass) identicalTo: nil
]

{ #category : 'tests' }
VerificationResultsUITest >> testGetElementColorReturnsNilWhenElementNotInDiagram [

	self assert: (resultsUI getElementColor: hiddenClass) identicalTo: nil
]

{ #category : 'tests' }
VerificationResultsUITest >> testHighlightElementDoesNotReapplyWhenAlreadyHighlighted [

	resultsUI highlightElement: firstClass.
	self assert: firstController diagramElement strokeColor equals: Color green.
	firstController diagramElement strokeColor: Color blue.
	resultsUI highlightElement: firstClass.
	self assert: firstController diagramElement strokeColor equals: Color blue
]

{ #category : 'tests' }
VerificationResultsUITest >> testHighlightElementIgnoresElementNotInDiagramAndRestoresPrevious [

	resultsUI highlightElement: firstClass.
	self assert: firstController diagramElement strokeColor equals: Color green.
	resultsUI highlightElement: hiddenClass.
	self assert: firstController diagramElement strokeColor equals: Color red.
	self assertEmpty: resultsUI highlighted
]

{ #category : 'tests' }
VerificationResultsUITest >> testHighlightElementSwitchesHighlightAndRestoresOriginalColor [

	resultsUI highlightElement: firstClass.
	self assert: firstController diagramElement strokeColor equals: Color green.
	self assert: secondController diagramElement strokeColor equals: Color orange.
	resultsUI highlightElement: secondClass.
	self assert: firstController diagramElement strokeColor equals: Color red.
	self assert: secondController diagramElement strokeColor equals: Color green
]

{ #category : 'tests' }
VerificationResultsUITest >> testInspectorTableInBuildsColumnsAndHighlightsOnSelection [

	| results message table |
	results := VerificationResults new.
	message := VerificationMessageError
		           createFor: firstClass
		           withVerification: AllowedSubtypesVerification
		           withText: 'Invalid subtype'.
	results addResult: message.
	resultsUI verificationResults: results.
	table := resultsUI inspectorTableIn: SpPresenter new.
	self assert: table class identicalTo: SpTablePresenter.
	self assertCollection: table items hasSameElements: { message }.
	self assert: (table columns collect: #title) equals: #( 'Severity' 'Object' 'Reason' 'Documentation' ).
	table selectIndex: 1.
	self assert: firstController diagramElement strokeColor equals: Color green
]

{ #category : 'tests' }
VerificationResultsUITest >> testNotifySelectChangedHighlightsMessageObjectAndIgnoresNil [

	| message |
	resultsUI notifySelectChanged: nil.
	self assertEmpty: resultsUI highlighted.
	message := VerificationMessageWarning
		           createFor: secondClass
		           withVerification: AllowedSubtypesVerification
		           withText: 'Warning message'.
	resultsUI notifySelectChanged: message.
	self assert: secondController diagramElement strokeColor equals: Color green
]
