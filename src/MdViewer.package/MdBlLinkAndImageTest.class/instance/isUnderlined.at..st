helpers
isUnderlined: aLabel at: anIndex

	^ (aLabel text attributesAt: anIndex) anySatisfy: [ :each | each isKindOf: BlTextDecorationAttribute ]