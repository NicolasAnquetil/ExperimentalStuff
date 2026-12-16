private
labelWithText: aBlText
	"A label showing aBlText; a click on a link run of it runs the link action."

	| label |
	label := ToLabel text: aBlText.
	label addEventHandlerOn: BlClickEvent do: [ :event | self openLinkOf: label at: event ].
	^ label