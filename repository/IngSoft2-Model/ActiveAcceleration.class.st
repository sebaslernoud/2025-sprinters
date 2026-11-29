Class {
	#name : 'ActiveAcceleration',
	#superclass : 'ActiveCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'querying' }
ActiveAcceleration >> bonusFor: aShip [

	^ polarity signed: 1
]
