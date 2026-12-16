tests
testQuoteIsIndented

	| label plain |
	label := self blockFor: '> quoted text'.
	plain := self blockFor: 'plain text'.
	self assert: label text asString equals: 'quoted text'.
	self assert: label padding left > plain padding left