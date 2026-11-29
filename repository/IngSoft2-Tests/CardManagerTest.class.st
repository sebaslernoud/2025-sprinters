Class {
	#name : 'CardManagerTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
CardManagerTest >> test000WhenNoReversePolarityIsActiveThenNoCellIsReversed [

	| cardManager |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	self assert: (cardManager polarityOfCell: 7) class equals: NormalPolarity
]

{ #category : 'tests' }
CardManagerTest >> test001WhenAReversePolarityIsActiveOnACellThenOnlyThatCellIsReversed [

	| cardManager |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	cardManager activate: (ActiveReversePolarity on: 7).
	self assert: (cardManager polarityOfCell: 7) class equals: ReversedPolarity.
	self assert: (cardManager polarityOfCell: 8) class equals: NormalPolarity
]

{ #category : 'tests' }
CardManagerTest >> test002WhenTwoReversePolarityAreActiveOnTheSameCellThenItIsNotReversed [

	| cardManager |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	cardManager activate: (ActiveReversePolarity on: 7).
	cardManager activate: (ActiveReversePolarity on: 7).
	self assert: (cardManager polarityOfCell: 7) class equals: NormalPolarity
]

{ #category : 'tests' }
CardManagerTest >> test003WhenOneOfTwoReversePolarityOnTheSameCellIsCancelledThenItIsReversedAgain [

	| cardManager firstReversePolarity |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	firstReversePolarity := ActiveReversePolarity on: 7.
	cardManager activate: firstReversePolarity.
	cardManager activate: (ActiveReversePolarity on: 7).
	cardManager cancel: firstReversePolarity.
	self assert: (cardManager polarityOfCell: 7) class equals: ReversedPolarity
]

{ #category : 'tests' }
CardManagerTest >> test004WhenReversePolarityIsActiveOnTwoDifferentCellsThenBothAreReversed [

	| cardManager |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	cardManager activate: (ActiveReversePolarity on: 7).
	cardManager activate: (ActiveReversePolarity on: 3).
	self assert: (cardManager polarityOfCell: 7) class equals: ReversedPolarity.
	self assert: (cardManager polarityOfCell: 3) class equals: ReversedPolarity
]

{ #category : 'tests' }
CardManagerTest >> test005WhenAReversePolarityIsReversedThenItsCellIsNotReversed [

	| cardManager reversePolarity |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	reversePolarity := ActiveReversePolarity on: 7.
	cardManager activate: reversePolarity.
	reversePolarity reverse.
	self assert: (cardManager polarityOfCell: 7) class equals: NormalPolarity
]

{ #category : 'tests' }
CardManagerTest >> test006WhenOneOfTwoReversePolarityOnTheSameCellIsReversedThenTheCellIsReversed [

	| cardManager reversePolarity |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	reversePolarity := ActiveReversePolarity on: 7.
	cardManager activate: reversePolarity.
	cardManager activate: (ActiveReversePolarity on: 7).
	reversePolarity reverse.
	self assert: (cardManager polarityOfCell: 7) class equals: ReversedPolarity
]

{ #category : 'tests' }
CardManagerTest >> test007WhenAReversePolarityIsReversedTwiceThenItsCellIsReversedAgain [

	| cardManager reversePolarity |
	cardManager := CardManager with: (FixedDeck with: #(  )).
	reversePolarity := ActiveReversePolarity on: 7.
	cardManager activate: reversePolarity.
	reversePolarity reverse.
	reversePolarity reverse.
	self assert: (cardManager polarityOfCell: 7) class equals: ReversedPolarity
]
