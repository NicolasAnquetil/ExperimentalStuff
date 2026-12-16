private
linkLabelFor: inlineElements
	"A label with the inline text of inlineElements; a click on a link run of it runs the link action."

	| label |
	label := ToLabel text: (self inlineTextOfAll: inlineElements).
	label addEventHandlerOn: BlClickEvent do: [ :event | self openLinkOf: label at: event ].
	^ label