"
End-to-end tests verifying validation session and GUI reactivity on OntoUML packages (UML metamodel without announcers), covering stereotype edits, deletion and undo, hidden-before-run highlights, off-diagram markers, and generalization set preservation.
"
Class {
	#name : 'OPOntoUMLValidationReactivityTest',
	#superclass : 'TestCase',
	#instVars : [
		'umlPackage',
		'project',
		'projectController',
		'diagramController',
		'windowsBefore'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Validators',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Validators'
}

{ #category : 'running' }
OPOntoUMLValidationReactivityTest >> setUp [

	| diagram |
	super setUp.
	windowsBefore := (self currentWorld submorphs select: [ :eachMorph | eachMorph isSystemWindow ]) asIdentitySet.
	OPValidationRegistry resetDefault.
	OPValidationSettings resetDefault.
	umlPackage := OPUMLPackage new
		              name: 'OntoUmlReactivityModel';
		              yourself.
	umlPackage profileApplications add: (OPUMLProfileApplication new
			 appliedProfile: OntoUMLProfileFactory profile;
			 yourself).
	project := OPProject named: 'OntoUML Validation Reactivity'.
	project addModel: umlPackage.
	diagram := OPOpenPonkDiagram forModelElement: umlPackage.
	project addDiagram: diagram.
	projectController := OPProjectController forProject: project.
	diagramController := OPUmlPackageDiagramController new.
	projectController addDiagramController: diagramController.
	diagramController
		canvasPresenter: OPHeadlessCanvasPresenter new;
		diagramElement: diagram;
		model: umlPackage
]

{ #category : 'running' }
OPOntoUMLValidationReactivityTest >> tearDown [

	OPValidationRegistry default closeAll.
	OPValidationRegistry resetDefault.
	OPValidationSettings resetDefault.
	windowsBefore ifNotNil: [
			self currentWorld submorphs copy
				select: [ :eachMorph | eachMorph isSystemWindow and: [ (windowsBefore includes: eachMorph) not ] ]
				thenDo: #delete ].
	diagramController := nil.
	projectController := nil.
	project := nil.
	umlPackage := nil.
	windowsBefore := nil.
	super tearDown
]

{ #category : 'tests' }
OPOntoUMLValidationReactivityTest >> testGeneralizationSetNotPrunedAndNotMarkedOffDiagram [

	| kindClass subKindClass roleClass rigidGen antiRigidGen generalizationSet gui undoManager kindViewModel validator |
	kindClass := OPUMLClass new
		             name: 'Person';
		             yourself.
	kindClass applyStereotype: OntoUMLKind new.
	subKindClass := OPUMLClass new
		                name: 'Man';
		                yourself.
	subKindClass applyStereotype: OntoUMLSubKind new.
	roleClass := OPUMLClass new
		             name: 'Employee';
		             yourself.
	roleClass applyStereotype: OntoUMLRole new.
	rigidGen := OPUMLGeneralization new
		            general: kindClass;
		            specific: subKindClass;
		            yourself.
	antiRigidGen := OPUMLGeneralization new
		                general: kindClass;
		                specific: roleClass;
		                yourself.
	generalizationSet := OPUMLGeneralizationSet new
		                     name: 'MixedRigidity';
		                     yourself.
	generalizationSet generalizations
		add: rigidGen;
		add: antiRigidGen.
	umlPackage packagedElements
		add: kindClass;
		add: subKindClass;
		add: roleClass;
		add: generalizationSet.
	diagramController showAllElements.

	validator := OPOntoUMLValidator forAntipatterns.
	self
		assert: ((validator liveObjectsIn: umlPackage) includes: generalizationSet)
		description: 'Validator live objects must include OPUMLGeneralizationSet even though OPViewModelRegistry does not'.

	gui := OPValidationResultsGUI openForDiagramController: diagramController validator: validator.
	self
		deny: (gui session isObjectOffDiagram: generalizationSet)
		description: 'Non-diagrammed OPUMLGeneralizationSet must never be reported as off-diagram'.
	self
		assert: (gui resultsTable items anySatisfy: [ :eachMessage | eachMessage objectReference == rigidGen ])
		description: 'GSRig antipattern must report generalization warning'.

	"With auto-refresh disabled, editing an unrelated class must NOT prune generalization diagnostics"
	gui autoRefreshCheckBox state: false.
	undoManager := diagramController undoManager.
	kindViewModel := diagramController viewModelRegistry viewModelFor: kindClass.
	undoManager inTransactionLabeled: 'Rename Person' do: [
			undoManager execute: (OPPropertyChangeCommand
					 viewModel: kindViewModel
					 selector: #name
					 oldValue: 'Person'
					 newValue: 'Human') ].
	self assert: gui session isStale description: 'Editing with auto-refresh off must mark session stale'.
	self
		assert: (gui resultsTable items anySatisfy: [ :eachMessage | eachMessage objectReference == rigidGen ])
		description: 'Generalization diagnostic must remain intact while results are stale'
]

{ #category : 'tests' }
OPOntoUMLValidationReactivityTest >> testVerificationReactsToStereotypeEditDeleteUndoAndHiddenBeforeRunOnUmlPackage [

	| roleClass gui undoManager roleViewModel stereotypeAccessor roleShape theme |
	roleClass := OPUMLClass new
		             name: 'Student';
		             yourself.
	roleClass applyStereotype: OntoUMLRole new.
	umlPackage packagedElements add: roleClass.
	diagramController showWithoutDependentInDiagramModel: roleClass.
	theme := diagramController diagramElement diagramTheme.

	gui := OPValidationResultsGUI openForDiagramController: diagramController validator: OPOntoUMLValidator forVerifications.
	gui session autoRefreshScheduler: [ :delayMilliseconds :actionBlock |
			actionBlock value.
			nil ].
	self denyEmpty: gui resultsTable items.
	roleShape := (diagramController controllerForModel: roleClass) roassalShape.
	self assert: roleShape borderColor equals: theme errorColor.

	"Changing stereotype from Role to Kind via OPPropertyChangeCommand fixes all verification errors via auto-refresh"
	undoManager := diagramController undoManager.
	roleViewModel := diagramController viewModelRegistry viewModelFor: roleClass.
	stereotypeAccessor := roleViewModel descriptionStereotypeContent accessor.
	undoManager inTransactionLabeled: 'Change stereotype' do: [
			undoManager execute: (OPPropertyChangeCommand
					 viewModel: roleViewModel
					 selector: #stereotype
					 accessor: stereotypeAccessor
					 oldValue: 'Role'
					 newValue: 'Kind') ].
	self assertEmpty: gui resultsTable items.
	self deny: gui session isStale description: 'Auto-refresh must clear stale state on OntoUML package edit'.

	"Undo restores Role stereotype, diagnostics, and red highlight"
	undoManager undo.
	self denyEmpty: gui resultsTable items.
	self assert: roleShape borderColor equals: theme errorColor.

	"Deleting Role prunes ghost rows immediately; Undo restores them"
	undoManager
		inTransactionLabeled: 'Remove Role'
		do: [ undoManager execute: (OPRemoveModelElementCommand model: roleClass projectController: projectController) ].
	self assertEmpty: gui resultsTable items.

	undoManager undo.
	self denyEmpty: gui resultsTable items.
	roleShape := (diagramController controllerForModel: roleClass) roassalShape.
	self assert: roleShape borderColor equals: theme errorColor.

	"Hiding Role marks it (off-diagram) without staleness; hidden-before-run highlights when shown"
	undoManager
		inTransactionLabeled: 'Hide Role'
		do: [ undoManager execute: (OPHideDiagramElementCommand model: roleClass diagramController: diagramController) ].
	self assert: (gui objectDisplayNameFor: gui resultsTable items first) equals: roleClass asString , ' (off-diagram)'.
	self deny: gui session isStale description: 'Hiding an OntoUML class must not mark validation stale'.
	gui rerunButton click.
	undoManager undo.
	roleShape := (diagramController controllerForModel: roleClass) roassalShape.
	self assert: roleShape borderColor equals: theme errorColor.
	self assert: (gui objectDisplayNameFor: gui resultsTable items first) equals: roleClass asString
]
