Class {
	#name : 'NormalPolarity',
	#superclass : 'Polarity',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'transformation' }
NormalPolarity >> invert: aPolarity [

	^ aPolarity reversed
]

{ #category : 'converting' }
NormalPolarity >> reversed [

	^ ReversedPolarity new
]

{ #category : 'as yet unclassified' }
NormalPolarity >> scopeFor: anEffect [

	^ anEffect scope
]

{ #category : 'accessing' }
NormalPolarity >> signed: aNumber [

	^ aNumber
]
