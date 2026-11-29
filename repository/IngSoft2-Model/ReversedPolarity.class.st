Class {
	#name : 'ReversedPolarity',
	#superclass : 'Polarity',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
ReversedPolarity >> allies: aCollectionOfShips [

	^ #(  )
]

{ #category : 'transformation' }
ReversedPolarity >> invert: aPolarity [

	^ aPolarity
]

{ #category : 'testing' }
ReversedPolarity >> isOnTheSideOf: aShip against: anOpponent hiredBy: aHirer [

	^ anOpponent == aHirer
]

{ #category : 'converting' }
ReversedPolarity >> reversed [

	^ NormalPolarity new
]

{ #category : 'as yet unclassified' }
ReversedPolarity >> scopeFor: anEffect [

	^ anEffect scope reversed
]

{ #category : 'accessing' }
ReversedPolarity >> signed: aNumber [

	^ aNumber negated 
]
