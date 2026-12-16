visiting - inline elements
visitAnnotation: anAnnotationBlock
	"An annotation without a dedicated block class: the same warning as the Morphic viewer."

	^ ('>>> Annotation ''{1}'' is not defined <<<' format: { anAnnotationBlock name }) asRopedText