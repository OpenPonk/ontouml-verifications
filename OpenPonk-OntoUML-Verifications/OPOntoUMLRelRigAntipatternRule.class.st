"
I am verification for RelRig anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for RelRig anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForRelRig.
"
Class {
	#name : 'OPOntoUMLRelRigAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelRigAntipatternRule class >> abbreviation [
	^ 'RelRig'.
]

{ #category : 'accessing' }
OPOntoUMLRelRigAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLRelRigAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLRelRigAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'validating' }
OPOntoUMLRelRigAntipatternRule >> validateObject: aVerifiedRelator inModel: aVerifiedModel [

	| associations |
	associations := OntoUMLModelQuery
		                getAssociationsFrom: aVerifiedModel
		                withStereotype: OntoUMLMediation
		                filterBy: [ :association | association memberEnds anySatisfy: [ :end | end type = aVerifiedRelator ] ].

	(associations anySatisfy: [ :association |
			 association memberEnds anySatisfy: [ :end |
					 end type ~= aVerifiedRelator and: [
						 (OntoUMLModelQuery isStereotypeOf: end type oclKindOf: 'RigidSortal') and: [ end isReadOnly not ] ] ] ]) ifFalse: [ ^ {  } ].

	^ { (self
		   warningFor: aVerifiedRelator
		   text:
		   (String streamContents: [ :stream |
			    stream << 'Relator ' << aVerifiedRelator name << ' is directly conected to rigid element' ])) }
]
