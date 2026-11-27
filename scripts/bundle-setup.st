"Run headless by build-bundle.sh, after -u has brought the image to the current
Cuis update. Arguments: package files to install, in order (dependencies
first, TypeShapes last). Loads them, leaves only the workbench open, saves and
quits. Any error is printed and quits with exit code 1 without saving."
| out |
out := StdIOWriteStream stdout.
[
	out nextPutAll: 'Cuis update level: '; print: SystemVersion current highestUpdate; newLine; flush.
	Smalltalk startUpScriptArguments do: [ :path | | entry before |
		entry := path asFileEntry.
		before := CodePackage installedPackages size.
		CodePackageFile installPackage: entry.
		CodePackage installedPackages size > before
			ifFalse: [ self error: 'Could not install ', entry name ].
		out nextPutAll: 'Installed '; nextPutAll: entry name; newLine; flush ].
	"The code font: read JetBrains Mono into the image and make it the default, as in the dev image."
	FontFamily readIfNeeded: DirectoryEntry trueTypeFontsDirectory / 'JetBrainsMono'.
	(FontFamily familyNamed: 'JetBrains Mono NL') ifNil: [ self error: 'JetBrains Mono did not load' ].
	FontFamily defaultFamilyName: 'JetBrains Mono NL' defaultPointSize: 12.
	out nextPutAll: 'Fonts: '; print: FontFamily familyNames asArray; newLine; flush.
	"Close whatever the fresh image opens at startup; only the workbench stays."
	UISupervisor ui submorphs copy do: [ :each | (each isKindOf: SystemWindow) ifTrue: [ each delete ] ].
	"Looked up when run: the script is compiled before TypeShapes is loaded."
	(Smalltalk at: #TSWorkbench ifAbsent: [ self error: 'TypeShapes did not load' ]) open.
	out nextPutAll: 'Workbench open, saving.'; newLine; flush.
	UISupervisor whenUIinSafeState: [ Smalltalk saveAndQuit ] ]
		on: Error
		do: [ :e | | context |
			out nextPutAll: 'Bundle setup failed: ', e messageText; newLine.
			context := e signalerContext.
			12 timesRepeat: [ context ifNotNil: [ out nextPutAll: '  '; print: context; newLine. context := context sender ] ].
			out flush.
			Smalltalk quitPrimitive: 1 ]
