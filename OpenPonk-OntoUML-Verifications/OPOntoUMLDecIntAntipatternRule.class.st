"
I am verification for DecInt anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for DecInt anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForDecInt.
"
Class {
	#name : 'OPOntoUMLDecIntAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLDecIntAntipatternRule class >> abbreviation [
	^ 'DecInt'.
]

{ #category : 'constants' }
OPOntoUMLDecIntAntipatternRule class >> allowedSupertypes [
	^ { OntoUMLMixin. OntoUMLRoleMixin. OntoUMLCategory. OntoUMLPhaseMixin. }
]

{ #category : 'accessing' }
OPOntoUMLDecIntAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLDecIntAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLDecIntAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLSubKind. OntoUMLPhase. OntoUMLMode. OntoUMLRole. OntoUMLRelator.}.
]

{ #category : 'verification' }
OPOntoUMLDecIntAntipatternRule >> getConcreteParentsFor: aVerifiedObject from: aVerifiedModel [
	| suspiciousParents |
	suspiciousParents :=  (OntoUMLModelQuery getParentsOf: aVerifiedObject)
				reject: [ :element |
					 self class allowedSupertypes includes: (OntoUMLModelQuery getStereotypeClass: element) ].
	^ suspiciousParents reject: [ :parent |
		(OntoUMLModelQuery getGeneralizationsFrom: aVerifiedModel
			filterBy: [ :generalization | generalization general = parent ])
				anySatisfy: [ :generalization | generalization generalizationSets anySatisfy: 
					[ :genSet | (genSet isCovering) ]. ]. ].
]

{ #category : 'validating' }
OPOntoUMLDecIntAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| supertypes |
	supertypes := self getConcreteParentsFor: aVerifiedObject from: aVerifiedModel.
	supertypes size > 1 ifFalse: [ ^ {  } ].
	"ifTrue"
	^ { (self
		   warningFor: aVerifiedObject
		   text:
		   (String streamContents: [ :stream |
			    stream << 'Element ' << aVerifiedObject name << ' has more than one non-abstract parent.' ])) }
]
