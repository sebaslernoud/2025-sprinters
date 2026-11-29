Class {
	#name : 'ReversalCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
ReversalCard >> applyBy: aShip targeting: anActiveCard in: aGame [

	aGame reverse: anActiveCard
]

{ #category : 'playing' }
ReversalCard >> validatePlayBy: aShip in: aGame [

	^ self
]
