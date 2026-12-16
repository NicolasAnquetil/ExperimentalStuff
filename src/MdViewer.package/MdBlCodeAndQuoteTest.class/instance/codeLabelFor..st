helpers
codeLabelFor: aString
	"The label of the code block of aString (inside its scrollable element)."

	^ ((self blockFor: aString) allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) first