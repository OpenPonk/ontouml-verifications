"
A model command that removes visual verification and antipattern highlight markers from the OntoUML diagram.
"
Class {
	#name : 'OPOntoUMLRemoveHighlightsCommand',
	#superclass : 'OPRemoveValidationHighlightsCommand',
	#category : 'OpenPonk-OntoUML-Verifications-Commands',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Commands'
}

{ #category : 'testing' }
OPOntoUMLRemoveHighlightsCommand class >> canBeExecutedInEditor: anEditor [

	^ OntoUMLProfileFactory isAppliedTo: anEditor
]

{ #category : 'activation' }
OPOntoUMLRemoveHighlightsCommand class >> modelMenuActivation [
	<classAnnotation>
	^ OPModelMenuActivation
		byItemOf: OPOntoUMLVerificationMenuGroup
		order: 30
		for: OPEditor
]

{ #category : 'accessing' }
OPOntoUMLRemoveHighlightsCommand >> defaultMenuIcon [

	^ OntoUMLIcons ontoumlIcon
]
