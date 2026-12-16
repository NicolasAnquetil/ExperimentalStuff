private
wheel: aVector over: anElement in: aSpace
	"Enqueue a mouse wheel event like the OS host does, over the center of anElement."

	aSpace enqueueEvent: (BlMouseWheelEvent new
			 isTouch: false;
			 vector: aVector;
			 position: anElement bounds inSpace bounds center;
			 yourself).
	aSpace settle