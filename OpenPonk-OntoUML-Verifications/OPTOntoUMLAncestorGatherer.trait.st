"
Trait providing utility methods to traverse and gather ancestral hierarchies for model elements.
"
Trait {
	#name : 'OPTOntoUMLAncestorGatherer',
	#category : 'OpenPonk-OntoUML-Verifications-Traits',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Traits'
}

{ #category : 'utilities' }
OPTOntoUMLAncestorGatherer classSide >> getAncestorsFor: aChild [
	| ancestorSet |
	ancestorSet := Set new.
	self getAncestorsFor: aChild into: ancestorSet.
	^ ancestorSet.
]

{ #category : 'utilities' }
OPTOntoUMLAncestorGatherer classSide >> getAncestorsFor: aTarget into: aAncestorsSet [ 
	aTarget generalizations do: [ :generalization | 
		(aAncestorsSet includes: generalization general) ifFalse: [ 
			aAncestorsSet add: generalization general.
			self getAncestorsFor: generalization general into: aAncestorsSet. ]. ].
]
