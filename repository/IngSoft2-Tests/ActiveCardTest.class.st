Class {
	#name : 'ActiveCardTest',
	#superclass : 'TestCase',
	#instVars : [
		'ship1',
		'ship2'
	],
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
ActiveCardTest >> setUp [

	super setUp.
	ship1 := Ship create: 'ship 1'.
	ship2 := Ship create: 'ship 2'
]

{ #category : 'tests' }
ActiveCardTest >> test000WhenASpeedIsActiveThenOnlyItsTargetGetsOneMore [

	| speed |
	speed := ActiveSpeed on: ship1.
	self assert: (speed bonusFor: ship1) equals: 1.
	self assert: (speed bonusFor: ship2) equals: 0
]

{ #category : 'tests' }
ActiveCardTest >> test001WhenASpeedIsReversedThenItsTargetGetsOneLess [

	| speed |
	speed := ActiveSpeed on: ship1.
	speed reverse.
	self assert: (speed bonusFor: ship1) equals: -1.
	self assert: (speed bonusFor: ship2) equals: 0
]

{ #category : 'tests' }
ActiveCardTest >> test002WhenAnAccelerationIsReversedThenEveryShipGetsOneLess [

	| acceleration |
	acceleration := ActiveAcceleration new.
	acceleration reverse.
	self assert: (acceleration bonusFor: ship1) equals: -1.
	self assert: (acceleration bonusFor: ship2) equals: -1
]

{ #category : 'tests' }
ActiveCardTest >> test003WhenASpeedIsReversedTwiceThenItsTargetGetsOneMoreAgain [

	| speed |
	speed := ActiveSpeed on: ship1.
	speed reverse.
	speed reverse.
	self assert: (speed bonusFor: ship1) equals: 1
]
