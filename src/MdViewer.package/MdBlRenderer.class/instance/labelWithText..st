private
labelWithText: aBlText
	"A multi-line label showing aBlText on one line (its words are not wrapped, so a table column fits its widest cell); a click on a link word runs the link action."

	| label |
	label := ToLabel text: aBlText.
	label beMultiLine.
	label addEventHandlerOn: BlClickEvent do: [ :event | self openLinkOf: label at: event ].
	^ label