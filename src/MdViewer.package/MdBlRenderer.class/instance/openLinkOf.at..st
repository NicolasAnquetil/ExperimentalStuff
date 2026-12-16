private
openLinkOf: aLabel at: aClickEvent
	"Run the link action on the URL of the link on the character under the click. A click on no word (right of the last word of a line, in the padding) opens nothing."

	| words |
	words := aLabel innerElement children flatCollect: [ :line | line children ].
	words detect: [ :each | each boundsInSpace containsPoint: aClickEvent position ] ifFound: [ :word |
			(word text attributesAt: (self characterIndexIn: word at: aClickEvent position))
				detect: [ :each | each class = MdBlLinkAttribute ]
				ifFound: [ :link | linkAction value: link url ] ]