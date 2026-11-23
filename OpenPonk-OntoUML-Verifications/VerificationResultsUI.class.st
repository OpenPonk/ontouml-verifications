"
I am class responsible for creating UI for VerificationRestults.
"
Class {
	#name : 'VerificationResultsUI',
	#superclass : 'Object',
	#instVars : [
		'verificationResults',
		'controller',
		'highlighted'
	],
	#category : 'OpenPonk-OntoUML-Verifications-UI',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'UI'
}

{ #category : 'instance creation' }
VerificationResultsUI class >> createUIFor: aVerificationResults withControllers: aControllers [
	| verUI |
	verUI := self new.
	verUI verificationResults: aVerificationResults;
	controller: aControllers.
	^ verUI.
]

{ #category : 'accessing' }
VerificationResultsUI >> changeElementColor: anElement toColor: aColor [

	self controller controllers detect: [ :aController | aController model = anElement ] ifFound: [ :aController |
			| diagramElement |
			diagramElement := aController diagramElement.
			(diagramElement exists and: [ diagramElement class canUnderstand: #strokeColor: ]) ifTrue: [
				diagramElement strokeColor: aColor ] ]
]

{ #category : 'accessing' }
VerificationResultsUI >> controller [
	^ controller .
]

{ #category : 'accessing' }
VerificationResultsUI >> controller: aController [
	controller := aController.
]

{ #category : 'accessing' }
VerificationResultsUI >> getElementColor: anElement [

	^ self controller controllers
		  detect: [ :aController | aController model = anElement ]
		  ifFound: [ :aController |
				  | diagramElement |
				  diagramElement := aController diagramElement.
				  (diagramElement exists and: [ diagramElement class canUnderstand: #strokeColor ]) ifTrue: [ diagramElement strokeColor ] ]
		  ifNone: [ nil ]
]

{ #category : 'accessing' }
VerificationResultsUI >> highlightElement: anElement [

	| originalColor |
	(highlighted includesKey: anElement) ifTrue: [ ^ self ].
	highlighted keysAndValuesDo: [ :element :color | self changeElementColor: element toColor: color ].
	highlighted := Dictionary new.
	originalColor := self getElementColor: anElement.
	originalColor ifNil: [ ^ self ].
	highlighted at: anElement put: originalColor.
	self changeElementColor: anElement toColor: Color green
]

{ #category : 'accessing' }
VerificationResultsUI >> highlighted [

	^ highlighted
]

{ #category : 'initialization' }
VerificationResultsUI >> initialize [

	super initialize.
	highlighted := Dictionary new
]

{ #category : 'gt-inspector-extension' }
VerificationResultsUI >> inspectorTableIn: aBuilder [

	<inspectorPresentationOrder: -15 title: 'Results'>
	^ aBuilder newTable
		  beResizable;
		  items: self verificationResults results asArray;
		  whenSelectedDo: [ :item | self notifySelectChanged: item ];
		  addColumn: (SpStringTableColumn new
				   title: 'Severity';
				   evaluated: #severity;
				   width: 55);
		  addColumn:
		  (SpStringTableColumn title: 'Object' evaluated: #objectReference);
		  addColumn:
		  (SpStringTableColumn title: 'Reason' evaluated: #messageText);
		  addColumn: (SpLinkTableColumn
				   title: 'Documentation'
				   evaluated: #documentationReference
				   url: #documentationReference)
]

{ #category : 'accessing' }
VerificationResultsUI >> notifySelectChanged: aSelection [
	aSelection ifNotNil: [ self highlightElement: aSelection objectReference. ].
]

{ #category : 'accessing' }
VerificationResultsUI >> verificationResults [
	^ verificationResults.
]

{ #category : 'accessing' }
VerificationResultsUI >> verificationResults: aVerificationResults [ 
	verificationResults := aVerificationResults.
]
