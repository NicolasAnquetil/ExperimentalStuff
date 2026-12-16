tests
testUnknownAnnotationShowsTheSameWarningAsTheMorphicViewer

	self assert: (self labelOf: 'a {!foo|k=v!} z') text asString equals: 'a >>> Annotation ''foo'' is not defined <<< z'