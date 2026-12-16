visiting main API
visit: aMicElement
	"Microdown's #accept: of MicFootnoteBlock, MicNoteBlock and MicCitationBlock does not answer the visitor's result (it answers the block): send their visit message directly."

	aMicElement class = MicFootnoteBlock ifTrue: [ ^ self visitFootnote: aMicElement ].
	aMicElement class = MicNoteBlock ifTrue: [ ^ self visitNote: aMicElement ].
	aMicElement class = MicCitationBlock ifTrue: [ ^ self visitCitation: aMicElement ].
	^ aMicElement accept: self