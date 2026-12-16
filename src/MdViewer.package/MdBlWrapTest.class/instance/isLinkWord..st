helpers
isLinkWord: aWord

	^ (aWord text attributesAt: 1) anySatisfy: [ :each | each isKindOf: MdBlLinkAttribute ]