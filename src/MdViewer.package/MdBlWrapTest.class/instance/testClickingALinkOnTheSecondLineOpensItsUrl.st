tests
testClickingALinkOnTheSecondLineOpensItsUrl

	| urls |
	urls := self
		        urlsOpenedByClickingWord: [ :word :words |
		        (self isLinkWord: word) and: [ word boundsInSpace top > words first boundsInSpace top ] ]
		        in: self longText , '[docs](http://x.org/docs) end'.
	self assert: urls equals: #( 'http://x.org/docs' )