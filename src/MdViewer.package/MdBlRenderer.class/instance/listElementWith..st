private
listElementWith: itemElements

	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :c |
			  c horizontal matchParent.
			  c vertical fitContent ];
		  addChildren: itemElements;
		  yourself