tests
testClickingALinkOpensItsUrlThroughTheLinkAction
	| renderer opened document |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: '[go there](http://x.org/a)'.
	self layOut: document.
	(self wordsOf: document children first) first eventSimulator click.
	space settle.
	self assert: opened asArray equals: #( 'http://x.org/a' )