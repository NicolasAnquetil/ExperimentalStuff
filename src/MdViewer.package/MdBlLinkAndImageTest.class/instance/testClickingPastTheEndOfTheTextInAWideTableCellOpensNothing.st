tests
testClickingPastTheEndOfTheTextInAWideTableCellOpensNothing
	"The first cell of the second row is a link, wider than its text because of the wider cell above it in the same column."

	self assertEmpty: (self urlsOpenedByClickingLabelWithText: 'go' in: '| a very long header text | b |
|---|---|
| [go](u) | c |')