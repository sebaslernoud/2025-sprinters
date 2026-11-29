Class {
	#name : 'Polarity',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
Polarity >> allies: aCollectionOfShips [

	self subclassResponsibility
]

{ #category : 'transformation' }
Polarity >> invert: aPolarity [

	self subclassResponsibility
]

{ #category : 'testing' }
Polarity >> isOnTheSideOf: aShip against: anOpponent hiredBy: aHirer [

	self subclassResponsibility
]

{ #category : 'converting' }
Polarity >> reversed [

	self subclassResponsibility
]

{ #category : 'as yet unclassified' }
Polarity >> scopeFor: anEffect [

	self subclassResponsibility
]

{ #category : 'accessing' }
Polarity >> signed: aNumber [

	self subclassResponsibility
]
