helpers
isLinkWord: aWord
	"Whether some character of aWord carries a link."

	^ (1 to: aWord text size) anySatisfy: [ :index |
		  (aWord text attributesAt: index) anySatisfy: [ :each | each isKindOf: MdBlLinkAttribute ] ]