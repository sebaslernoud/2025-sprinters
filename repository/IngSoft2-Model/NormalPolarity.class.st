Class {
	#name : 'NormalPolarity',
	#superclass : 'Polarity',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
NormalPolarity >> allies: aCollectionOfShips [

	^ aCollectionOfShips
]

{ #category : 'transformation' }
NormalPolarity >> invert: aPolarity [

	^ aPolarity reversed
]

{ #category : 'testing' }
NormalPolarity >> isOnTheSideOf: aShip against: anOpponent hiredBy: aHirer [

	^ aShip == aHirer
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
