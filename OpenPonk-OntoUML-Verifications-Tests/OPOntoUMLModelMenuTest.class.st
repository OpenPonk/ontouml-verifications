"
Verifies activation rules, profile guards, and Commander 1 menu items in the OntoUML model menu.
"
Class {
	#name : 'OPOntoUMLModelMenuTest',
	#superclass : 'TestCase',
	#instVars : [
		'toolbarPresenter',
		'mockWorkbench',
		'projectController'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Commands',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Commands'
}

{ #category : 'private' }
OPOntoUMLModelMenuTest >> closeWindowsOpenedAfter: aWindowSnapshot [

	self currentWorld submorphs
		select: [ :eachMorph | eachMorph isSystemWindow and: [ (aWindowSnapshot includes: eachMorph) not ] ]
		thenDo: [ :eachWindow | eachWindow delete ]
]

{ #category : 'private' }
OPOntoUMLModelMenuTest >> openEditorWithOntoUmlRoleClass [

	| umlPlugin testEditor umlPackage roleClass diagram |
	umlPlugin := OPPluginRegistry default plugins detect: [ :eachPluginCandidate |
		             eachPluginCandidate isKindOf: OPUmlClassEditorPlugin ].
	umlPackage := OPUMLPackage new
		              name: 'OntoUmlTestModel';
		              yourself.
	umlPackage profileApplications add: (OPUMLProfileApplication new
			 appliedProfile: OntoUMLProfileFactory profile;
			 yourself).
	roleClass := OPUMLClass new
		             name: 'Student';
		             yourself.
	roleClass applyStereotype: OntoUMLRole new.
	umlPackage packagedElements add: roleClass.
	projectController project addModel: umlPackage.
	diagram := OPOpenPonkDiagram new
		           modelElement: umlPackage;
		           yourself.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	testEditor openEmptyModel: umlPackage.
	testEditor diagramController diagramElement: diagram.
	testEditor diagramController showWithoutDependentInDiagramModel: roleClass.
	^ testEditor
]

{ #category : 'running' }
OPOntoUMLModelMenuTest >> setUp [
	super setUp.
	projectController := OPProjectController new.
	projectController project: OPProject new.
	mockWorkbench := Mock new.
	mockWorkbench stub projectController willReturn: projectController.
	mockWorkbench stub workbench willReturn: mockWorkbench.
	mockWorkbench stub announcer willReturn: Announcer new.
	toolbarPresenter := OPWorkbenchToolbar newApplication: SpApplication defaultApplication.
	toolbarPresenter owner: mockWorkbench
]

{ #category : 'running' }
OPOntoUMLModelMenuTest >> tearDown [
	toolbarPresenter := nil.
	mockWorkbench := nil.
	projectController := nil.
	super tearDown
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testExecuteDetectAntiPatternsCommand [

	| testEditor windowsBefore toolContext command elementController newWindows |
	testEditor := self openEditorWithOntoUmlRoleClass.
	elementController := testEditor diagramController controllers anyOne.
	elementController diagramElement strokeColor: Color red.
	windowsBefore := (self currentWorld submorphs select: [ :eachMorph | eachMorph isSystemWindow ]) asIdentitySet.
	[
		toolContext := CmdSimpleToolContext for: testEditor.
		command := OPOntoUMLDetectAntiPatternsCommand new.
		command readParametersFromContext: toolContext.
		command prepareFullExecutionInContext: toolContext.
		command execute.
		self assert: elementController diagramElement strokeColor equals: Color black.
		newWindows := self currentWorld submorphs select: [ :eachMorph |
			              eachMorph isSystemWindow and: [ (windowsBefore includes: eachMorph) not ] ].
		self denyEmpty: newWindows ] ensure: [ self closeWindowsOpenedAfter: windowsBefore ]
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testExecuteRemoveHighlightsCommand [

	| testEditor toolContext command elementController |
	testEditor := self openEditorWithOntoUmlRoleClass.
	elementController := testEditor diagramController controllers anyOne.
	elementController diagramElement strokeColor: Color red.
	toolContext := CmdSimpleToolContext for: testEditor.
	command := OPOntoUMLRemoveHighlightsCommand new.
	command readParametersFromContext: toolContext.
	command prepareFullExecutionInContext: toolContext.
	command execute.
	self assert: elementController diagramElement strokeColor equals: Color black
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testExecuteVerifyModelCommand [

	| testEditor windowsBefore toolContext command elementController |
	testEditor := self openEditorWithOntoUmlRoleClass.
	elementController := testEditor diagramController controllers anyOne.
	windowsBefore := (self currentWorld submorphs select: [ :eachMorph | eachMorph isSystemWindow ]) asIdentitySet.
	[
		toolContext := CmdSimpleToolContext for: testEditor.
		command := OPOntoUMLVerifyModelCommand new.
		command readParametersFromContext: toolContext.
		command prepareFullExecutionInContext: toolContext.
		command execute.
		self assert: elementController diagramElement strokeColor equals: Color red ] ensure: [
		self closeWindowsOpenedAfter: windowsBefore ]
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testModelMenuActivationSpecs [

	| verifyActivation detectActivation removeActivation |
	verifyActivation := OPOntoUMLVerifyModelCommand modelMenuActivation.
	detectActivation := OPOntoUMLDetectAntiPatternsCommand modelMenuActivation.
	removeActivation := OPOntoUMLRemoveHighlightsCommand modelMenuActivation.
	self assert: verifyActivation menuGroup identicalTo: OPOntoUMLVerificationMenuGroup.
	self assert: verifyActivation menuItemOrder equals: 10.
	self assert: detectActivation menuGroup identicalTo: OPOntoUMLVerificationMenuGroup.
	self assert: detectActivation menuItemOrder equals: 20.
	self assert: removeActivation menuGroup identicalTo: OPOntoUMLVerificationMenuGroup.
	self assert: removeActivation menuItemOrder equals: 30
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testModelMenuContainsNoOntoUmlCommandsWhenGenericUmlEditorFocusedWithoutProfile [
	"Verifies that generic UML editor without OntoUML profile does not contain any OntoUML-specific commands."

	| umlPlugin testEditor modelMenuItem subMenuNames |
	umlPlugin := OPPluginRegistry default plugins detect: [ :eachPluginCandidate |
		             eachPluginCandidate isKindOf: OPUmlClassEditorPlugin ].
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	testEditor openEmptyModel: OPUMLPackage new.

	toolbarPresenter focusedEditor: testEditor.
	modelMenuItem := toolbarPresenter menu menuGroups first menuItems detect: [ :eachMenuItem | eachMenuItem name = 'Model' ].

	subMenuNames := modelMenuItem subMenu menuGroups flatCollect: [ :eachGroup |
		                eachGroup menuItems collect: [ :eachItem | eachItem name ] ].
	self denyCollection: subMenuNames includesAny: #( 'Patterns' 'Verification' 'Transform to UML' )
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testModelMenuContainsOntoUmlCommandsWhenUmlEditorHasOntoUmlProfile [
	"Verifies that Model menu is enabled and contains OntoUML verification items when OntoUML profile is applied."

	| umlPlugin testEditor umlPackage ontoProfile profileApplication modelMenuItem subMenuNames |
	umlPlugin := OPUmlClassEditorPlugin new.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	umlPackage := OPUMLPackage new.
	ontoProfile := OntoUMLProfileFactory profile.
	profileApplication := OPUMLProfileApplication new appliedProfile: ontoProfile.
	umlPackage profileApplications add: profileApplication.
	testEditor openEmptyModel: umlPackage.

	toolbarPresenter focusedEditor: testEditor.
	modelMenuItem := toolbarPresenter menu menuGroups first menuItems detect: [ :eachMenuItem | eachMenuItem name = 'Model' ].

	self assert: modelMenuItem isEnabled description: 'Model menu item must be enabled when OntoUML profile is applied'.
	subMenuNames := modelMenuItem subMenu menuGroups flatCollect: [ :eachGroup |
		                eachGroup menuItems collect: [ :eachItem | eachItem name ] ].
	self assertCollection: subMenuNames includesAll: #( 'Verification' )
]

{ #category : 'tests' }
OPOntoUMLModelMenuTest >> testVerificationSubMenuContainsAllVerificationCommandsWhenOntoUmlProfileApplied [
	"Verifies that Verification submenu contains all 3 verification items."

	| umlPlugin testEditor umlPackage ontoProfile profileApplication modelMenuItem verificationItems verificationNames |
	umlPlugin := OPPluginRegistry default plugins detect: [ :eachPluginCandidate |
		             eachPluginCandidate isKindOf: OPUmlClassEditorPlugin ].
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	umlPackage := OPUMLPackage new.
	ontoProfile := OntoUMLProfileFactory profile.
	profileApplication := OPUMLProfileApplication new appliedProfile: ontoProfile.
	umlPackage profileApplications add: profileApplication.
	testEditor openEmptyModel: umlPackage.

	toolbarPresenter focusedEditor: testEditor.
	modelMenuItem := toolbarPresenter menu menuGroups first menuItems detect: [ :eachMenuItem | eachMenuItem name = 'Model' ].
	verificationItems := modelMenuItem subMenu menuGroups flatCollect: [ :eachGroup |
		                     eachGroup menuItems select: [ :eachItem | eachItem name = 'Verification' ] ].
	self denyEmpty: verificationItems.
	verificationNames := verificationItems first subMenu menuGroups flatCollect: [ :eachGroup |
		                     eachGroup menuItems collect: [ :eachItem | eachItem name ] ].
	self assertCollection: verificationNames includesAll: #( 'Verify model' 'Detect anti-patterns' 'Remove highlights' )
]
