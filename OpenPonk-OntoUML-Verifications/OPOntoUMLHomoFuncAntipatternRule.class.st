"
I am verification for HomoFunc anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for HomoFunc anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForHomoFunc.
"
Class {
	#name : 'OPOntoUMLHomoFuncAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeAntipatternRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLHomoFuncAntipatternRule class >> abbreviation [
	^ 'HomoFunc'.
]

{ #category : 'accessing' }
OPOntoUMLHomoFuncAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLHomoFuncAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLComponentOf. }.
]

{ #category : 'testing' }
OPOntoUMLHomoFuncAntipatternRule >> hasKindAsAncestor: aElement [
	^ (OntoUMLModelQuery getAncestorsFor: aElement)
	 		anySatisfy:	[ :ancestor | 
				(self class getStereotype: ancestor) class = OntoUMLKind. ].
]

{ #category : 'testing' }
OPOntoUMLHomoFuncAntipatternRule >> isFunctionalComplex: aElement in: aModel [

	| stereotype sortalDescendants |
	(aElement oclIsKindOf: #Class) ifFalse: [ ^ false ].
	stereotype := OntoUMLModelQuery getStereotype: aElement.
	"if aElement stereotype = kind -> return true"
	stereotype class = OntoUMLKind ifTrue: [ ^ true ].
	"if aElement stereotype is either subkind, role or phase, and it has kind as direct or indirect parent -> return true"
	({
		 OntoUMLSubKind.
		 OntoUMLRole.
		 OntoUMLPhase } includes: stereotype class) ifTrue: [ ^ self hasKindAsAncestor: aElement ].
	"if aElement stereotype is non-sortal and all its sortal descendants fulfill previous two conditions -> return true"
	(OntoUMLModelQuery is: stereotype oclKindOf: 'MixinClass') ifFalse: [ ^ false ].
	sortalDescendants := self sortalDescendantsOf: aElement in: aModel.
	^ sortalDescendants isNotEmpty and: [
		  sortalDescendants allSatisfy: [ :eachDescendant | self isFunctionalComplex: eachDescendant in: aModel ] ]
]

{ #category : 'validating' }
OPOntoUMLHomoFuncAntipatternRule >> validateObject: aVerifiedAssociation inModel: aVerifiedModel [

	| whole partEnd wholeAncestorsAndDescendants |
	whole := OntoUMLModelQuery getSourceFrom: aVerifiedAssociation.
	partEnd := OntoUMLModelQuery getTargetEndFrom: aVerifiedAssociation.
	"lowerBound multiplicity for part must be >= 2"
	partEnd lower >= 2 ifFalse: [ ^ {  } ].
	"whole has to be functional complex"
	(self isFunctionalComplex: whole in: aVerifiedModel) ifFalse: [ ^ {  } ].
	"whole cannot have any other direct or indirect componentOf connections"
	wholeAncestorsAndDescendants := self sortalDescendantsOf: whole in: aVerifiedModel.
	wholeAncestorsAndDescendants addAll: (self ancestorsAndSelfOf: whole).
	((OntoUMLModelQuery getAssociationsFrom: aVerifiedModel withStereotype: OntoUMLComponentOf) anySatisfy: [ :componentOf |
			 (wholeAncestorsAndDescendants includes: componentOf memberEnds first type) and: [
				 componentOf memberEnds second type ~= partEnd type ] ]) ifTrue: [ ^ {  } ].
	^ { (self warningFor: whole text: (String streamContents: [ :stream |
				    stream nextPutAll: 'Functional complex '.
				    whole name ifNotNil: [ :wholeName |
						    stream nextPutAll: wholeName.
						    stream nextPut: Character space ].
				    stream nextPutAll: 'is composed from single unique type of part.' ])) }
]
