"
I am verification for GSRig anti-pattern. 

Overriden methods: verifiedClass, verifyObject:withModel:

Documentation for GSRig anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForGSRig.
"
Class {
	#name : 'OPOntoUMLGSRigAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLGSRigAntipatternRule class >> abbreviation [
	^ 'GSRig'.
]

{ #category : 'constants' }
OPOntoUMLGSRigAntipatternRule class >> getAntiRigidTypes [
	^ { OntoUMLRole. OntoUMLRoleMixin. OntoUMLPhase. OntoUMLPhaseMixin. }.
]

{ #category : 'constants' }
OPOntoUMLGSRigAntipatternRule class >> getRigidTypes [
	^ {  OntoUMLKind. OntoUMLSubKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLRelator. OntoUMLMode. OntoUMLQuality. OntoUMLCategory. }.
]

{ #category : 'accessing' }
OPOntoUMLGSRigAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLGSRigAntipatternRule class >> targetClass [
	^ OPUMLGeneralizationSet.
]

{ #category : 'verification' }
OPOntoUMLGSRigAntipatternRule >> createWarningMessagesFor: aGenSet [

	^ aGenSet generalizations collect: [ :generalization |
			  self warningFor: generalization text: (String streamContents: [ :stream |
						   stream << 'Generalization set ' << (aGenSet name ifNil: [ 'unnamed' ])
						   << ' contains rigid subtype that has both rigid and anti-rigid subtype.' ]) ]
]

{ #category : 'verification' }
OPOntoUMLGSRigAntipatternRule >> includesAntiRigidSubtype: aVerifiedGeneralizationSet [
	^ (aVerifiedGeneralizationSet generalizations anySatisfy: 
		[ :generalization | self class getAntiRigidTypes includes: 
			(OntoUMLModelQuery getStereotypeClass: generalization specific). ]).
	
]

{ #category : 'verification' }
OPOntoUMLGSRigAntipatternRule >> includesRigidSubtype: aVerifiedGeneralizationSet [
	^ (aVerifiedGeneralizationSet generalizations anySatisfy: 
		[ :generalization | self class getRigidTypes includes: 
			(OntoUMLModelQuery getStereotypeClass: generalization specific). ]).
	
]

{ #category : 'verification' }
OPOntoUMLGSRigAntipatternRule >> isSupertypeRigid: aVerifiedGeneralizationSet [
	^ (aVerifiedGeneralizationSet generalizations allSatisfy: 
		[ :generalization | self class getRigidTypes includes: 
			(OntoUMLModelQuery getStereotypeClass: generalization general). ]).
	
]

{ #category : 'validating' }
OPOntoUMLGSRigAntipatternRule >> validateObject: aVerifiedGeneralizationSet inModel: aVerifiedModel [

	^ ((self isSupertypeRigid: aVerifiedGeneralizationSet) and:
		   ((self includesRigidSubtype: aVerifiedGeneralizationSet) and: (self includesAntiRigidSubtype: aVerifiedGeneralizationSet)))
		  ifFalse: [ {  } ]
		  ifTrue: [ self createWarningMessagesFor: aVerifiedGeneralizationSet ]
]
