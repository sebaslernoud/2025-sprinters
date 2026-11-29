Class {
	#name : 'PolarityTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
PolarityTest >> test000WhenANormalPolarityIsReversedThenItIsReversed [

	self assert: NormalPolarity new reversed class equals: ReversedPolarity
]

{ #category : 'tests' }
PolarityTest >> test001WhenAReversedPolarityIsReversedThenItIsNormal [

	self assert: ReversedPolarity new reversed class equals: NormalPolarity
]

{ #category : 'tests' }
PolarityTest >> test002WhenANormalPolaritySignsANumberThenItKeepsItsSign [

	self assert: (NormalPolarity new signed: 1) equals: 1
]

{ #category : 'tests' }
PolarityTest >> test003WhenAReversedPolaritySignsANumberThenItChangesItsSign [

	self assert: (ReversedPolarity new signed: 1) equals: -1
]

{ #category : 'tests' }
PolarityTest >> test004WhenANormalPolarityInvertsAnotherPolarityThenItTurnsIt [

	self assert: (NormalPolarity new invert: NormalPolarity new) class equals: ReversedPolarity.
	self assert: (NormalPolarity new invert: ReversedPolarity new) class equals: NormalPolarity
]

{ #category : 'tests' }
PolarityTest >> test005WhenAReversedPolarityInvertsAnotherPolarityThenItDoesNotChangeIt [

	self assert: (ReversedPolarity new invert: NormalPolarity new) class equals: NormalPolarity.
	self assert: (ReversedPolarity new invert: ReversedPolarity new) class equals: ReversedPolarity
]

{ #category : 'tests' }
PolarityTest >> test006WhenAPolarityGivesTheScopeOfAnEffectThenTheReversedOneGivesTheOpposite [

	| ship1 ship2 ships |
	ship1 := Ship create: 'ship 1'.
	ship2 := Ship create: 'ship 2'.
	ships := { ship1. ship2 }.
	self
		assert: ((NormalPolarity new scopeFor: BlackHole new) shipsAffectedWhen: ship1 landsAmong: ships) asArray
		equals: { ship1 }.
	self
		assert: ((ReversedPolarity new scopeFor: BlackHole new) shipsAffectedWhen: ship1 landsAmong: ships) asArray
		equals: { ship2 }
]
