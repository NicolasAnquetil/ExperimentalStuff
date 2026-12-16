tests
testNestedListIsIndentedMoreThanItsParent

	| list item nested deeper |
	list := self listFor: '- a
  - b
    - c
- d'.
	self assert: list children size equals: 2.
	item := list children first.
	self assert: (self contentOf: item) text asString equals: 'a'.
	self assert: item children size equals: 2.
	nested := item children second.
	self assert: nested children size equals: 1.
	self assert: (self contentOf: nested children first) text asString equals: 'b'.
	self assert: nested padding left > list padding left.
	"paddings are relative to the parent: a deeper list is nested in the indented one"
	deeper := nested children first children second.
	self assert: (self contentOf: deeper children first) text asString equals: 'c'.
	self assert: deeper padding left > 0