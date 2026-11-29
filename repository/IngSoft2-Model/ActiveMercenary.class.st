Class {
	#name : 'ActiveMercenary',
	#superclass : 'ActiveCard',
	#instVars : [
		'hirer',
		'mercenary'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance ' }
ActiveMercenary class >> hiredBy: aShip mercenary: anotherShip [

	aShip == anotherShip ifTrue: [
		^ Error signal: 'A ship can not hire itself as a mercenary' ].
	^ self new initializeHiredBy: aShip mercenary: anotherShip
]

{ #category : 'querying' }
ActiveMercenary >> hasHired: aShip [

	^ mercenary == aShip
]

{ #category : 'querying' }
ActiveMercenary >> helpersOf: aShip against: anOpponent [

	^ (mercenary ~~ aShip and: [
		   polarity isOnTheSideOf: aShip against: anOpponent hiredBy: hirer ])
		  ifTrue: [ { mercenary } ]
		  ifFalse: [ #(  ) ]
]

{ #category : 'initialization' }
ActiveMercenary >> initializeHiredBy: aShip mercenary: anotherShip [

	hirer := aShip.
	mercenary := anotherShip
]

{ #category : 'querying' }
ActiveMercenary >> mercenariesOf: aShip [

	^ polarity allies: (aShip == hirer
			   ifTrue: [ { mercenary } ]
			   ifFalse: [ #(  ) ])
]
