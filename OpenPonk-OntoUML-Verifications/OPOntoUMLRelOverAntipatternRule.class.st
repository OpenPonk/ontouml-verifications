"
I am verification for RelOver anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for RelOver anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForRelOver.
"
Class {
	#name : 'OPOntoUMLRelOverAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeAntipatternRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelOverAntipatternRule class >> abbreviation [
	^ 'RelOver'.
]

{ #category : 'accessing' }
OPOntoUMLRelOverAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLRelOverAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'verification' }
OPOntoUMLRelOverAntipatternRule >> checkForOverlap: aMediatedEnds [

	^ self hasAncestorOverlapIn: (aMediatedEnds collect: #type)
]

{ #category : 'verification' }
OPOntoUMLRelOverAntipatternRule >> checkUpperMultiplicityFor: aMediatedEnds [

	^ (self totalUpperMultiplicityOf: aMediatedEnds) > 2
]

{ #category : 'verification' }
OPOntoUMLRelOverAntipatternRule >> getMediatedEndsFor: aRelator from: aModel [	
	^ (OntoUMLModelQuery getAssociationsFrom: aModel
			withStereotype: OntoUMLMediation
			filterBy: [ :mediation |
				mediation memberEnds first type = aRelator or: mediation memberEnds second type = aRelator. ])
			flatCollect:  [ :mediation | mediation memberEnds reject: [ :end | end type = aRelator ]. ].

	
]

{ #category : 'validating' }
OPOntoUMLRelOverAntipatternRule >> validateObject: aVerifiedRelator inModel: aVerifiedModel [

	| mediatedEnds mixins |
	mediatedEnds := self getMediatedEndsFor: aVerifiedRelator from: aVerifiedModel.
	mediatedEnds ifEmpty: [ ^ {  } ].
	mixins := mediatedEnds select: [ :end | OntoUMLModelQuery isStereotypeOf: end type oclKindOf: 'MixinClass' ] thenCollect: #type.
	((self checkUpperMultiplicityFor: mediatedEnds) and: [
		 (self checkForOverlap: mediatedEnds) or: [ self checkOverlapForMixins: mixins from: aVerifiedModel ] ]) ifFalse: [ ^ {  } ].
	^ { (self warningFor: aVerifiedRelator text: (String streamContents: [ :stream |
				    stream << 'Relator '.
				    stream << (self displayNameFor: aVerifiedRelator).
				    stream << ' is mediated by multiple elements with possible overlap.' ])) }
]
