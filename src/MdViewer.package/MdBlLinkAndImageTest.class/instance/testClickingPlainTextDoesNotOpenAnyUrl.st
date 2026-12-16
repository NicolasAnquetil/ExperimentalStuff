tests
testClickingPlainTextDoesNotOpenAnyUrl
	| renderer opened document |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: 'a long stretch of plain text before a [l](http://x.org/a)'.
	self layOut: document.
	document children first eventSimulator click.
	space settle.
	self assertEmpty: opened