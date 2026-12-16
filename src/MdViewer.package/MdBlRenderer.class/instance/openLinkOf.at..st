private
openLinkOf: aLabel at: aClickEvent
	"Run the link action on the URL of the link under the click, if the click is on a link. A click right of the text (a cell wider than its text) is on no character."

	| inner point |
	inner := aLabel innerElement.
	point := inner globalPointToLocal: aClickEvent position.
	point x - inner padding left > inner paragraph width ifTrue: [ ^ self ].
	(aLabel text attributesAt: (inner indexAtScreenPosition: point))
		detect: [ :each | each class = MdBlLinkAttribute ]
		ifFound: [ :link | linkAction value: link url ]