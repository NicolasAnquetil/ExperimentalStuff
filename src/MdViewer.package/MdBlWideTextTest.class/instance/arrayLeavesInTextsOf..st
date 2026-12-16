helpers
arrayLeavesInTextsOf: anElement
	"The BlCollectionRope leaves backed by an Array in the texts of every ToLabel and word element under anElement."

	| leaves collect |
	leaves := OrderedCollection new.
	collect := nil.
	collect := [ :rope |
	           rope children
		           ifEmpty: [ rope collection isArray ifTrue: [ leaves add: rope ] ]
		           ifNotEmpty: [ :children | children do: collect ] ].
	(anElement allChildrenBreadthFirstSelect: [ :each | (each isKindOf: ToLabel) or: [ each isKindOf: ToLabelMultiLineTextElement ] ])
		do: [ :each |
				| text |
				text := each text.
				[ text isKindOf: BlRopedText ] whileFalse: [ text := text text ].
				collect value: text rope ].
	^ leaves