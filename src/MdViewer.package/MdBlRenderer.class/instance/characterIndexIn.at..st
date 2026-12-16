private
characterIndexIn: aWordElement at: aPositionInSpace
	"Answer the index of the character of aWordElement under aPositionInSpace. The element answers the cursor index nearest to the position, a boundary between two characters: the character is the one right of the boundary when the position is right of it, else the one left of it."

	| local cursor |
	local := aWordElement globalPointToLocal: aPositionInSpace.
	cursor := aWordElement indexAtScreenPosition: local.
	^ (local x >= (aWordElement screenPositionAt: cursor) x
		   ifTrue: [ cursor + 1 ]
		   ifFalse: [ cursor ]) clampBetween: 1 and: aWordElement text size