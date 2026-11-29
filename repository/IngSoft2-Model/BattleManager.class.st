Class {
	#name : 'BattleManager',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'private' }
BattleManager >> battleRollOf: aShip against: anOpponent in: aGame [

	^ (aGame helpersOf: aShip against: anOpponent)
		  inject: (aGame rollFor: aShip)
		  into: [ :total :helper | total + (aGame rollFor: helper) ]
]

{ #category : 'private' }
BattleManager >> defeat: aShip by: aWinner in: aGame [

	aGame sendToStart: aShip.
	aGame damage: aShip.
	(aGame helpersOf: aShip against: aWinner) do: [ :helper |
		aGame damage: helper ]
]

{ #category : 'playing' }
BattleManager >> fightBetween: shipA and: shipB in: aGame [

	| resultA resultB |
	[
	resultA := self battleRollOf: shipA against: shipB in: aGame.
	resultB := self battleRollOf: shipB against: shipA in: aGame.
	resultA = resultB ] whileTrue.
	resultA > resultB
		ifTrue: [ self defeat: shipB by: shipA in: aGame ]
		ifFalse: [ self defeat: shipA by: shipB in: aGame ]
]

{ #category : 'playing' }
BattleManager >> resolveBattlesOf: aShip in: aGame [

	((aGame shipsAt: aShip location) copyWithout: aShip) do: [ :enemy |
		(self shouldFight: aShip with: enemy in: aGame) ifTrue: [
			self fightBetween: aShip and: enemy in: aGame ] ]
]

{ #category : 'private' }
BattleManager >> shouldFight: aShip with: anEnemy in: aGame [

	^ aShip location = anEnemy location and: [
		  (aGame areAllied: aShip with: anEnemy) not ]
]
