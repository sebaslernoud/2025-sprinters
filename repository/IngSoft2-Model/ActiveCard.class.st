Class {
	#name : 'ActiveCard',
	#superclass : 'Object',
	#instVars : [
		'polarity'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'querying' }
ActiveCard >> bonusFor: aShip [

	^ 0
]

{ #category : 'querying' }
ActiveCard >> hasHired: aShip [

	^ false
]

{ #category : 'querying' }
ActiveCard >> helpersOf: aShip against: anOpponent [

	^ #(  )
]

{ #category : 'initialization' }
ActiveCard >> initialize [

	super initialize.
	polarity := NormalPolarity new
]

{ #category : 'querying' }
ActiveCard >> mercenariesOf: aShip [

	^ #(  )
]

{ #category : 'highlighting' }
ActiveCard >> reverse [

	polarity := polarity reversed
]

{ #category : 'querying' }
ActiveCard >> reversesCell: aCell [

	^ false
]
