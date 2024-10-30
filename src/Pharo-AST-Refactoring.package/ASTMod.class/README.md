Created to refactor tests in FamixDiff

replaces calls of the form:
  `self assert: (<entity1> identityMatch: <entity2> resolver: <aResolver>)`
by
  `self assertIdentityMatch: <entity1> to: <entity2>`

works for #assert: and #deny:
works for #identityMatch:, #moveMatch:, #renameMatch:

use: `ASTMod new runOnClass: FamixDiffEntitiesMoveTest change: 'Move'.`
