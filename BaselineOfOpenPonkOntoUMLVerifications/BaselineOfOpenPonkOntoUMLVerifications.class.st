"
Metacello baseline for the OpenPonk OntoUML Verifications package, defining its package dependencies and load configurations.
"
Class {
	#name : 'BaselineOfOpenPonkOntoUMLVerifications',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfOpenPonkOntoUMLVerifications',
	#package : 'BaselineOfOpenPonkOntoUMLVerifications'
}

{ #category : 'baselines' }
BaselineOfOpenPonkOntoUMLVerifications >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec baseline: 'OpenPonkOntoUMLModelQuery-Plugin' with: [
					spec
						className: 'BaselineOfOpenPonkOntoUMLModelQuery';
						repository: 'github://OpenPonk/ontouml-modelquery';
						loads: 'plugin' ].
			spec project: 'OpenPonkOntoUMLModelQuery' copyFrom: 'OpenPonkOntoUMLModelQuery-Plugin' with: [ spec loads: 'default' ].
			spec package: 'OpenPonk-OntoUML-Verifications'.
			spec package: 'OpenPonk-OntoUML-Verifications-Tests' with: [ spec requires: #( 'OpenPonk-OntoUML-Verifications' ) ].
			spec
				group: 'plugin'
				with: #( 'OpenPonkOntoUMLModelQuery-Plugin' 'OpenPonk-OntoUML-Verifications' 'OpenPonk-OntoUML-Verifications-Tests' ).
			spec
				group: 'default'
				with: #( OpenPonkOntoUMLModelQuery 'OpenPonk-OntoUML-Verifications' 'OpenPonk-OntoUML-Verifications-Tests' ) ]
]
