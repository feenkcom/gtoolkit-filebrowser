Extension { #name : #AbstractFileReference }

{ #category : #'*GToolkit-FileBrowser' }
AbstractFileReference >> gtDefaultInspectorTool [
	^ (self exists and: [ self isDirectory and: [ self path isNetworkPath not ] ])
		ifTrue: [ GtPhlowCompositeTool new
				addTool: super gtDefaultInspectorTool;
				addTool: (GtFileBrowserFolderTool forFolder: self) ]
		ifFalse: [ super gtDefaultInspectorTool ]
]
