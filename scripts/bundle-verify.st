"Run headless by verify-bundle.sh inside an extracted bundle. Argument: a report file.
Checks that the helper is found and answers, then runs every TypeShapes test. Quits without saving."
| report items suite result |
report := Smalltalk startUpScriptArguments first.
items := TSBridge new itemsFor: 'let twice f x = f (f x);;'.
suite := TestSuite new.
(SystemOrganization listAtCategoryNamed: 'TypeShapes-Tests') do: [ :each |
	suite addTests: (Smalltalk at: each) buildSuite tests ].
result := suite run.
report asFileEntry fileContents: (String streamContents: [ :s |
	s nextPutAll: 'root: '; nextPutAll: TSBridge repositoryRoot; newLine.
	s nextPutAll: 'stdlib folder found: '; print: TSBridge new bundledStdlib asDirectoryEntry exists; newLine.
	s nextPutAll: 'prefix: '; nextPutAll: TSBridge new environmentPrefix; newLine.
	s nextPutAll: 'twice: '; nextPutAll: (items first isValue ifTrue: [ items first printed ] ifFalse: [ items first message ]); newLine.
	s nextPutAll: 'fonts: '; print: FontFamily familyNames asArray; newLine.
	s nextPutAll: 'tests: '; print: result runCount; nextPutAll: ' run, ';
		print: result passedCount; nextPutAll: ' passed, ';
		print: result failureCount; nextPutAll: ' failed, ';
		print: result errorCount; nextPutAll: ' errors'; newLine.
	result failures do: [ :each | s nextPutAll: 'FAILED '; print: each; newLine ].
	result errors do: [ :each | s nextPutAll: 'ERROR '; print: each; newLine ] ]).
Smalltalk quitPrimitive
