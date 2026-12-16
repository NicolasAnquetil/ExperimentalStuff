Purpose: turns a parsed Microdown document into one vertical Bloc element, block by block.
Collaborators: Microdown (MicRootBlock and its blocks, visited through MicrodownVisitor); Bloc (BlElement, BlLinearLayout) and Toplo (ToLabel) for the result; MdBlViewer (to come) displays it.
Invariants: the result of #render: is a BlElement with a vertical layout whose children are the document's blocks, in document order; the renderer builds elements only, it opens no window.
Main API: MdBlRenderer new renderString: aMicrodownString -> BlElement; MdBlRenderer new render: aMicRootBlock.