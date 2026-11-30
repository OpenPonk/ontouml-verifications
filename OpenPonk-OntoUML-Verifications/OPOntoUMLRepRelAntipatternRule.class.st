"
I am verification for RepRel anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for RepRel anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForRepRel.
"
Class {
	#name : 'OPOntoUMLRepRelAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#traits : 'OPTOntoUMLAncestorGatherer',
	#classTraits : 'OPTOntoUMLAncestorGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRepRelAntipatternRule class >> abbreviation [
	^ 'RepRel'.
]

{ #category : 'accessing' }
OPOntoUMLRepRelAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLRepRelAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLRepRelAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'verification' }
OPOntoUMLRepRelAntipatternRule >> createWarningMessageFor: aVerifiedObject [

	^ { (self
		   warningFor: aVerifiedObject
		   text: (self class getStereotype: aVerifiedObject) class name , ' may exist in two identical instances.') }
]

{ #category : 'verification' }
OPOntoUMLRepRelAntipatternRule >> getMediationsFor: aVerifiedObjects fromModel: aVerifiedModel [
	^ OntoUMLModelQuery getAssociationsFrom: aVerifiedModel
			withStereotype: OntoUMLMediation 
			filterBy: [ :association |
				(association memberEnds anySatisfy: [ :property |
					(aVerifiedObjects includes: property type) or: (aVerifiedObjects includes: property owningClass) ]) ]. 
	
]

{ #category : 'verification' }
OPOntoUMLRepRelAntipatternRule >> getUpperBoundMultiplicityOf: aMediation for: aVerifiedObjects [

	| multiplicity upperBound |
	multiplicity := (aMediation memberEnds select: [ :mediationProperty | aVerifiedObjects includes: mediationProperty type ]) first.
	upperBound := multiplicity upper.
	upperBound = '*' ifTrue: [ upperBound := Float infinity ].
	upperBound isNumber ifFalse: [ upperBound := 0 ].
	^ upperBound
]

{ #category : 'validating' }
OPOntoUMLRepRelAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [
 	| mediations verifiedObjectAndAncestors |
	verifiedObjectAndAncestors := self class getAncestorsFor: aVerifiedObject. 
	verifiedObjectAndAncestors add: aVerifiedObject.
	mediations := self getMediationsFor: verifiedObjectAndAncestors fromModel: aVerifiedModel. 
	mediations ifEmpty: [ ^ {} ].
	(mediations allSatisfy: [ :mediation | (self getUpperBoundMultiplicityOf: mediation for: verifiedObjectAndAncestors ) > 1]) ifTrue: [ ^ self createWarningMessageFor: aVerifiedObject ].
	^ {}.
	
]
