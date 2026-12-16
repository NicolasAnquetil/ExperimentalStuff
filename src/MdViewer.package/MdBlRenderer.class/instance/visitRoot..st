visiting
visitRoot: aRootBlock

	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :c |
				  c horizontal matchParent.
				  c vertical fitContent ];
		  addChildren: (aRootBlock children collect: [ :each | self visit: each ]);
		  yourself