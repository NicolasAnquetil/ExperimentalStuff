private
openLinkOf: aLabel at: aClickEvent
	"Run the link action on the URL of the link under the click, if the click is on a link."

	| inner index |
	inner := aLabel innerElement.
	index := inner indexAtScreenPosition: (inner globalPointToLocal: aClickEvent position).
	(aLabel text attributesAt: index)
		detect: [ :each | each class = MdBlLinkAttribute ]
		ifFound: [ :link | linkAction value: link url ]