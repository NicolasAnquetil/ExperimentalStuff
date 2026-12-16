helpers
urlsOpenedByClickingWord: aBlock in: aMicrodownString
	"Render aMicrodownString in the scroller, click the center of the first word of its paragraph for which aBlock (taking the word and the paragraph's words) is true, and answer the URLs the link action received."

	| opened renderer document words word |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: aMicrodownString.
	self layOutInScroller: document.
	words := self wordsOf: document.
	word := words detect: [ :each | aBlock value: each value: words ].
	word eventSimulator click.
	space settle.
	^ opened asArray