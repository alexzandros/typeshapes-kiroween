'From Cuis7.9 [latest update: #8340] on 26 November 2026 at 5:37:41 pm'!
'Description TypeShapes draws OCaml''s inferred types as shapes. It runs the oshapes helper (ocaml/ in the repository) through OSProcess and reads its JSON.'!
!provides: 'TypeShapes' '0.0.0'!
!requires: 'OSProcess' '0.0.0' '*.*.*'!
SystemOrganization addCategory: #'TypeShapes-Model'!
SystemOrganization addCategory: #'TypeShapes-Bridge'!
SystemOrganization addCategory: #'TypeShapes-Morphs'!
SystemOrganization addCategory: #'TypeShapes-UI'!
SystemOrganization addCategory: #'TypeShapes-Tests'!


!classDefinition: #TSShapeMorph category: #'TypeShapes-Morphs'!
BoxMorph subclass: #TSShapeMorph
	instanceVariableNames: 'type context'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSShapeMorph class' category: #'TypeShapes-Morphs'!
TSShapeMorph class
	instanceVariableNames: ''!

!classDefinition: #TSAtomMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSAtomMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSAtomMorph class' category: #'TypeShapes-Morphs'!
TSAtomMorph class
	instanceVariableNames: ''!

!classDefinition: #TSCrateMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSCrateMorph
	instanceVariableNames: 'label'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSCrateMorph class' category: #'TypeShapes-Morphs'!
TSCrateMorph class
	instanceVariableNames: ''!

!classDefinition: #TSGhostMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSGhostMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSGhostMorph class' category: #'TypeShapes-Morphs'!
TSGhostMorph class
	instanceVariableNames: ''!

!classDefinition: #TSBridgeTest category: #'TypeShapes-Tests'!
TestCase subclass: #TSBridgeTest
	instanceVariableNames: 'scratch'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Tests'!
!classDefinition: 'TSBridgeTest class' category: #'TypeShapes-Tests'!
TSBridgeTest class
	instanceVariableNames: ''!

!classDefinition: #TSModelTest category: #'TypeShapes-Tests'!
TestCase subclass: #TSModelTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Tests'!
!classDefinition: 'TSModelTest class' category: #'TypeShapes-Tests'!
TSModelTest class
	instanceVariableNames: ''!

!classDefinition: #TSMorphTest category: #'TypeShapes-Tests'!
TestCase subclass: #TSMorphTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Tests'!
!classDefinition: 'TSMorphTest class' category: #'TypeShapes-Tests'!
TSMorphTest class
	instanceVariableNames: ''!

!classDefinition: #TSBridge category: #'TypeShapes-Bridge'!
Object subclass: #TSBridge
	instanceVariableNames: 'helperPath timeoutSeconds'
	classVariableNames: 'RepositoryRoot'
	poolDictionaries: ''
	category: 'TypeShapes-Bridge'!
!classDefinition: 'TSBridge class' category: #'TypeShapes-Bridge'!
TSBridge class
	instanceVariableNames: ''!

!classDefinition: #TSField category: #'TypeShapes-Model'!
Object subclass: #TSField
	instanceVariableNames: 'name type isMutable'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSField class' category: #'TypeShapes-Model'!
TSField class
	instanceVariableNames: ''!

!classDefinition: #TSItem category: #'TypeShapes-Model'!
Object subclass: #TSItem
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSItem class' category: #'TypeShapes-Model'!
TSItem class
	instanceVariableNames: ''!

!classDefinition: #TSErrorItem category: #'TypeShapes-Model'!
TSItem subclass: #TSErrorItem
	instanceVariableNames: 'message'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSErrorItem class' category: #'TypeShapes-Model'!
TSErrorItem class
	instanceVariableNames: ''!

!classDefinition: #TSTypeItem category: #'TypeShapes-Model'!
TSItem subclass: #TSTypeItem
	instanceVariableNames: 'name params cases fields alias'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSTypeItem class' category: #'TypeShapes-Model'!
TSTypeItem class
	instanceVariableNames: ''!

!classDefinition: #TSValueItem category: #'TypeShapes-Model'!
TSItem subclass: #TSValueItem
	instanceVariableNames: 'name printed type'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSValueItem class' category: #'TypeShapes-Model'!
TSValueItem class
	instanceVariableNames: ''!

!classDefinition: #TSType category: #'TypeShapes-Model'!
Object subclass: #TSType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSType class' category: #'TypeShapes-Model'!
TSType class
	instanceVariableNames: ''!

!classDefinition: #TSArrow category: #'TypeShapes-Model'!
TSType subclass: #TSArrow
	instanceVariableNames: 'label arg res'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSArrow class' category: #'TypeShapes-Model'!
TSArrow class
	instanceVariableNames: ''!

!classDefinition: #TSConstructor category: #'TypeShapes-Model'!
TSType subclass: #TSConstructor
	instanceVariableNames: 'name args'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSConstructor class' category: #'TypeShapes-Model'!
TSConstructor class
	instanceVariableNames: ''!

!classDefinition: #TSObject category: #'TypeShapes-Model'!
TSType subclass: #TSObject
	instanceVariableNames: 'methods isOpen'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSObject class' category: #'TypeShapes-Model'!
TSObject class
	instanceVariableNames: ''!

!classDefinition: #TSTuple category: #'TypeShapes-Model'!
TSType subclass: #TSTuple
	instanceVariableNames: 'items'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSTuple class' category: #'TypeShapes-Model'!
TSTuple class
	instanceVariableNames: ''!

!classDefinition: #TSUnsupported category: #'TypeShapes-Model'!
TSType subclass: #TSUnsupported
	instanceVariableNames: 'printed'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSUnsupported class' category: #'TypeShapes-Model'!
TSUnsupported class
	instanceVariableNames: ''!

!classDefinition: #TSVar category: #'TypeShapes-Model'!
TSType subclass: #TSVar
	instanceVariableNames: 'name'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSVar class' category: #'TypeShapes-Model'!
TSVar class
	instanceVariableNames: ''!

!classDefinition: #TSVariantCase category: #'TypeShapes-Model'!
Object subclass: #TSVariantCase
	instanceVariableNames: 'name args fields'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Model'!
!classDefinition: 'TSVariantCase class' category: #'TypeShapes-Model'!
TSVariantCase class
	instanceVariableNames: ''!

!classDefinition: #TSShapeContext category: #'TypeShapes-Morphs'!
Object subclass: #TSShapeContext
	instanceVariableNames: 'ghostColors recursiveName'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSShapeContext class' category: #'TypeShapes-Morphs'!
TSShapeContext class
	instanceVariableNames: ''!

!classDefinition: #TSShapeFactory category: #'TypeShapes-Morphs'!
Object subclass: #TSShapeFactory
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSShapeFactory class' category: #'TypeShapes-Morphs'!
TSShapeFactory class
	instanceVariableNames: ''!

!classDefinition: #TSTheme category: #'TypeShapes-Morphs'!
Object subclass: #TSTheme
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSTheme class' category: #'TypeShapes-Morphs'!
TSTheme class
	instanceVariableNames: ''!


!TSShapeMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
setType: aType context: aContext
	type := aType.
	context := aContext.
	self layoutShape! !

!TSShapeMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
type
	^ type! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
drawCentered: aString on: aCanvas font: aFont color: aColor in: aRectangle
	| w |
	w := aFont widthOfString: aString.
	aCanvas
		drawString: aString
		at: (aRectangle center x - (w / 2)) @ (aRectangle center y - (aFont lineSpacing / 2))
		font: aFont
		color: aColor! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
drawDetailsOn: aCanvas
	"Letters, eyes, planks: anything drawn on top of the outline."! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
drawOn: aCanvas
	aCanvas
		strokeWidth: self strokeWidth
		color: self strokeColor
		fillColor: self fillColor
		do: [ self silhouetteOn: aCanvas in: self shapeRect ].
	self drawDetailsOn: aCanvas! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
fillColor
	^ Color gray! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
requiresVectorCanvas
	"Shapes are paths; only the vector canvas can draw them."
	^ true! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
shapeRect
	"The rectangle the outline is drawn in, inset so the stroke stays inside the morph."
	^ (0 @ 0 extent: self morphExtent) insetBy: self strokeWidth! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
silhouetteOn: aCanvas in: aRectangle
	"Add this shape's outline to the current path, without stroking it. Sockets reuse this to cut a hole of the same shape."
	aCanvas roundRectangleMinX: aRectangle left maxX: aRectangle right minY: aRectangle top maxY: aRectangle bottom rx: 4 ry: 4! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
strokeColor
	^ self fillColor darker darker! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
strokeWidth
	^ 2! !

!TSShapeMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
layoutShape
	"Size the morph to fit its shape. Subclasses with parts place them here."
	self morphExtent: self naturalExtent! !

!TSShapeMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
naturalExtent
	^ 30 @ 30! !

!TSShapeMorph class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
type: aType context: aContext
	^ self new setType: aType context: aContext! !

!TSAtomMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
atomName
	^ type baseName! !

!TSAtomMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
naturalExtent
	| n |
	n := self atomName.
	n = 'int' ifTrue: [ ^ 26 @ 26 ].
	n = 'float' ifTrue: [ ^ 28 @ 28 ].
	n = 'string' ifTrue: [ ^ 48 @ 20 ].
	n = 'bool' ifTrue: [ ^ 30 @ 27 ].
	n = 'char' ifTrue: [ ^ 26 @ 30 ].
	^ 32 @ 32! !

!TSAtomMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
fillColor
	"unit is a hollow ring: nothing inside."
	self isUnit ifTrue: [ ^ Color transparent ].
	^ TSTheme atomColorFor: self atomName! !

!TSAtomMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
isUnit
	^ self atomName = 'unit'! !

!TSAtomMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
silhouetteOn: aCanvas in: r
	"Each atom has its own outline, so they stay apart in greyscale."
	| n cx cy |
	n := self atomName.
	cx := r left + (r width / 2).
	cy := r top + (r height / 2).
	n = 'int' ifTrue: [
		^ aCanvas roundRectangleMinX: r left maxX: r right minY: r top maxY: r bottom rx: 3 ry: 3 ].
	n = 'string' ifTrue: [
		^ aCanvas roundRectangleMinX: r left maxX: r right minY: r top maxY: r bottom rx: r height / 2 ry: r height / 2 ].
	n = 'bool' ifTrue: [
		aCanvas moveTo: cx @ r top; lineTo: r right @ r bottom; lineTo: r left @ r bottom; closePath.
		^ self ].
	n = 'char' ifTrue: [
		aCanvas moveTo: cx @ r top; lineTo: r right @ cy; lineTo: cx @ r bottom; lineTo: r left @ cy; closePath.
		^ self ].
	aCanvas circleCenter: cx @ cy radius: (r width min: r height) / 2! !

!TSAtomMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
strokeColor
	self isUnit ifTrue: [ ^ TSTheme atomColorFor: 'unit' ].
	^ super strokeColor! !

!TSAtomMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
strokeWidth
	^ self isUnit ifTrue: [ 5 ] ifFalse: [ 2 ]! !

!TSCrateMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
setLabel: aString
	label := aString! !

!TSCrateMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
label
	"Unsupported types show OCaml's printed type."
	label ifNotNil: [ ^ label ].
	type ifNil: [ ^ '?' ].
	^ type isUnsupported ifTrue: [ type printed ] ifFalse: [ type printString ]! !

!TSCrateMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
naturalExtent
	| font |
	font := TSTheme codeFont.
	^ ((font widthOfString: self label) + 24) ceiling @ (font lineSpacing + 18) ceiling! !

!TSCrateMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
drawDetailsOn: aCanvas
	"Two planks across the crate, and the label between them."
	| r plank |
	r := self shapeRect.
	plank := self fillColor darker.
	aCanvas line: (r left + 2) @ (r top + 5) to: (r right - 2) @ (r top + 5) width: 2 color: plank.
	aCanvas line: (r left + 2) @ (r bottom - 5) to: (r right - 2) @ (r bottom - 5) width: 2 color: plank.
	self drawCentered: self label on: aCanvas font: TSTheme codeFont color: TSTheme ink in: r! !

!TSCrateMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
fillColor
	^ TSTheme crateColor! !

!TSCrateMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
silhouetteOn: aCanvas in: r
	aCanvas roundRectangleMinX: r left maxX: r right minY: r top maxY: r bottom rx: 2 ry: 2! !

!TSCrateMorph class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
label: aString context: aContext
	"A crate for something that has no type of its own here, such as a name."
	^ self new setLabel: aString; setType: nil context: aContext; yourself! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
drawDetailsOn: aCanvas
	"Two eyes, and the ghost's letter on its body."
	| r eyeY |
	r := self shapeRect.
	eyeY := r top + (r width * 0.36).
	aCanvas strokeWidth: 0.5 color: TSTheme darkInk fillColor: TSTheme darkInk do: [
		aCanvas ellipseCenter: (r left + (r width * 0.33)) @ eyeY radius: 2.5 @ 3.5.
		aCanvas ellipseCenter: (r left + (r width * 0.67)) @ eyeY radius: 2.5 @ 3.5 ].
	self
		drawCentered: type name
		on: aCanvas
		font: TSTheme ghostFont
		color: TSTheme darkInk
		in: (r left @ (eyeY + 4) corner: r right @ (r bottom - 6))! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
fillColor
	"See-through: a ghost can take any shape."
	^ self ghostColor alpha: 0.7! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
ghostColor
	^ context
		ifNil: [ TSTheme ghostPalette first ]
		ifNotNil: [ context ghostColorFor: type name ]! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
silhouetteOn: aCanvas in: r
	"A round head, straight sides and a wavy hem of three bumps."
	| l t w h rad k bumps step |
	l := r left. t := r top. w := r width. h := r height.
	rad := w / 2.
	k := rad * 0.5523.
	bumps := 3.
	step := w / bumps.
	aCanvas moveTo: l @ (t + rad).
	aCanvas cubicBezierTo: (l + rad) @ t control1: l @ (t + rad - k) control2: (l + rad - k) @ t.
	aCanvas cubicBezierTo: (l + w) @ (t + rad) control1: (l + rad + k) @ t control2: (l + w) @ (t + rad - k).
	aCanvas lineTo: (l + w) @ (t + h).
	1 to: bumps do: [ :i |
		aCanvas
			quadraticBezierTo: (l + w - (i * step)) @ (t + h)
			control: (l + w - ((i - 0.5) * step)) @ (t + h - 10) ].
	aCanvas closePath! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
strokeColor
	^ Color white alpha: 0.9! !

!TSGhostMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
naturalExtent
	^ 42 @ 50! !

!TSBridgeTest methodsFor: 'running' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
setUp
	"A scratch folder whose name needs shell quoting."
	scratch := '/tmp/typeshapes test it''s ', (Random new nextInteger: 1000000000) printString.
	OSProcess waitForCommand: 'mkdir -p ', (TSBridge shellQuote: scratch)! !

!TSBridgeTest methodsFor: 'running' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
tearDown
	OSProcess waitForCommand: 'rm -rf ', (TSBridge shellQuote: scratch)! !

!TSBridgeTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
fakeHelper: shellBody
	"Answer the path of an executable script that runs shellBody."
	| path |
	path := scratch, '/fake-helper'.
	path asFileEntry fileContents: '#!!/bin/sh
', shellBody, '
'.
	OSProcess waitForCommand: 'chmod +x ', (TSBridge shellQuote: path).
	^ path! !

!TSBridgeTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
tempFileCount
	^ ('/tmp' asDirectoryEntry files select: [ :each | each name beginsWith: 'typeshapes-' ]) size! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testErrorsDoNotStopChecking
	| items |
	items := TSBridge new itemsFor: 'let bad = 1 + "2";;
let ok = 2;;'.
	self assert: items size equals: 2.
	self assert: items first isError.
	self assert: (items first message includesSubString: 'string').
	self assert: items last isValue! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testHelperReadsSourceThroughQuotedPaths
	"The fake helper echoes valid JSON built from stdin, proving the input file reached it through a path with spaces and a quote."
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'read line; echo "{\"version\":1,\"items\":[{\"kind\":\"error\",\"message\":\"$line\"}]}"');
		itemsFor: 'hello from cuis'.
	self assert: items first message equals: 'hello from cuis'! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testMissingHelper
	| items |
	items := TSBridge new helperPath: scratch, '/nothing-here'; itemsFor: 'let x = 1;;'.
	self assert: items size equals: 1.
	self assert: items first isError.
	self assert: (items first message includesSubString: 'not found').
	self assert: (items first message includesSubString: 'make -C')! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testOutputThatIsNotJson
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'echo Segmentation fault; exit 139');
		itemsFor: 'let x = 1;;'.
	self assert: items first isError.
	self assert: (items first message includesSubString: 'did not answer JSON').
	self assert: (items first message includesSubString: 'Segmentation fault')! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testRealHelperInfersTypes
	| items |
	items := TSBridge new itemsFor: 'let compose f g x = f (g x);;'.
	self assert: items size equals: 1.
	self assert: items first isValue.
	self assert: items first printed equals: '(''a -> ''b) -> (''c -> ''a) -> ''c -> ''b'.
	self assert: items first type arguments size equals: 3! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testShellQuote
	self assert: (TSBridge shellQuote: 'plain') equals: '''plain'''.
	self assert: (TSBridge shellQuote: 'it''s') equals: '''it''\''''s'''! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testTempFilesAreRemoved
	| before |
	before := self tempFileCount.
	TSBridge new itemsFor: 'let x = 1;;'.
	self assert: self tempFileCount equals: before! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testTimeout
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'sleep 5');
		timeoutSeconds: 1;
		itemsFor: 'let x = 1;;'.
	self assert: items size equals: 1.
	self assert: (items first message includesSubString: 'longer than 1 seconds')! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testWrongVersion
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'echo ''{"version":99,"items":[]}''');
		itemsFor: 'let x = 1;;'.
	self assert: items first isError.
	self assert: (items first message includesSubString: 'version 99')! !

!TSModelTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
item: aJsonString
	^ TSItem fromJson: (Json readFrom: aJsonString readStream)! !

!TSModelTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
mapJson
	"('a -> 'b) -> 'a list -> 'b list, as the helper prints it."
	^ '{"k":"arrow","label":"","arg":{"k":"arrow","label":"","arg":{"k":"var","name":"a"},"res":{"k":"var","name":"b"}},"res":{"k":"arrow","label":"","arg":{"k":"con","name":"list","args":[{"k":"var","name":"a"}]},"res":{"k":"con","name":"list","args":[{"k":"var","name":"b"}]}}}'! !

!TSModelTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
type: aJsonString
	^ TSType fromJson: (Json readFrom: aJsonString readStream)! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testAtoms
	TSConstructor atomNames do: [ :each |
		self assert: (TSConstructor name: each args: #()) isAtom ].
	self deny: (self type: '{"k":"con","name":"list","args":[{"k":"con","name":"int","args":[]}]}') isAtom.
	self deny: (self type: '{"k":"con","name":"person","args":[]}') isAtom! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testClosedObject
	| t |
	t := self type: '{"k":"object","open":false,"methods":[{"name":"speak","type":{"k":"con","name":"string","args":[]}},{"name":"legs","type":{"k":"con","name":"int","args":[]}}]}'.
	self deny: t isOpen.
	self assert: (t methods collect: [ :each | each key ]) asArray equals: #('speak' 'legs')! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testCurriedArrowFlattens
	| t |
	t := self type: self mapJson.
	self assert: t isArrow.
	self assert: t arguments size equals: 2.
	self assert: t arguments first isArrow.
	self assert: t arguments last baseName equals: 'list'.
	self assert: t result isConstructor.
	self assert: t result args first name equals: 'b'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testErrorAndUnknownItems
	| e |
	e := self item: '{"kind":"error","message":"Error: This constant has type string"}'.
	self assert: e isError.
	self assert: (e message includesSubString: 'string').
	self assert: (self item: '{"kind":"module"}') isError.
	self assert: (TSItem fromJson: 'nonsense') isError! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testInlineRecordCase
	| i |
	i := self item: '{"kind":"type","name":"shape","params":[],"variant":[{"name":"Circle","args":[{"k":"con","name":"float","args":[]}]},{"name":"Rect","record":[{"name":"w","mutable":false,"type":{"k":"con","name":"float","args":[]}}]}]}'.
	self deny: i cases first hasRecord.
	self assert: i cases last hasRecord.
	self assert: i cases last fields first name equals: 'w'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testLabelledAndOptionalArguments
	| t |
	t := self type: '{"k":"arrow","label":"?sep","arg":{"k":"con","name":"option","args":[{"k":"con","name":"string","args":[]}]},"res":{"k":"arrow","label":"name","arg":{"k":"con","name":"string","args":[]},"res":{"k":"con","name":"string","args":[]}}}'.
	self assert: t isOptional.
	self assert: t steps last label equals: 'name'.
	self deny: t steps last isOptional! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testOpenObject
	"< speak : 'a; .. > -> 'a"
	| t |
	t := self type: '{"k":"arrow","label":"","arg":{"k":"object","open":true,"methods":[{"name":"speak","type":{"k":"var","name":"a"}}]},"res":{"k":"var","name":"a"}}'.
	self assert: t arg isObject.
	self assert: t arg isOpen.
	self assert: t arg methods first key equals: 'speak'.
	self deny: t hasPhantomResult! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testPhantomResult
	| loop id |
	loop := self type: '{"k":"arrow","label":"","arg":{"k":"var","name":"a"},"res":{"k":"var","name":"b"}}'.
	id := self type: '{"k":"arrow","label":"","arg":{"k":"var","name":"a"},"res":{"k":"var","name":"a"}}'.
	self assert: loop hasPhantomResult.
	self deny: id hasPhantomResult.
	self deny: (self type: self mapJson) hasPhantomResult! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testRecordItemWithMutableField
	| i |
	i := self item: '{"kind":"type","name":"person","params":[],"record":[{"name":"name","mutable":false,"type":{"k":"con","name":"string","args":[]}},{"name":"age","mutable":true,"type":{"k":"con","name":"int","args":[]}}]}'.
	self assert: i isRecord.
	self assert: (i fields collect: [ :each | each isMutable ]) asArray equals: #(false true).
	self assert: i printedHeader equals: 'type person'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testRecursiveVariantItem
	| i |
	i := self item: '{"kind":"type","name":"tree","params":[{"k":"var","name":"a"}],"variant":[{"name":"Leaf","args":[]},{"name":"Node","args":[{"k":"con","name":"tree","args":[{"k":"var","name":"a"}]},{"k":"var","name":"a"},{"k":"con","name":"tree","args":[{"k":"var","name":"a"}]}]}]}'.
	self assert: i isType.
	self assert: i isVariant.
	self deny: i isRecord.
	self assert: (i cases collect: [ :each | each name ]) asArray equals: #('Leaf' 'Node').
	self assert: i cases last args size equals: 3.
	self assert: i printedHeader equals: 'type ''a tree'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testStdlibPrefixDropped
	| t |
	t := self type: '{"k":"con","name":"Stdlib.ref","args":[{"k":"con","name":"int","args":[]}]}'.
	self assert: t baseName equals: 'ref'.
	self assert: t name equals: 'Stdlib.ref'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testTuple
	| t |
	t := self type: '{"k":"tuple","items":[{"k":"var","name":"a"},{"k":"var","name":"b"}]}'.
	self assert: t isTuple.
	self assert: t items size equals: 2.
	self assert: t variables asArray equals: #('a' 'b')! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testUnknownOrMalformedBecomesCrate
	self assert: (self type: '{"k":"unsupported","printed":"[> `Red ]"}') isUnsupported.
	self assert: (self type: '{"k":"package"}') isUnsupported.
	self assert: (self type: '{"k":"arrow"}') isUnsupported.
	self assert: (TSType fromJson: 42) isUnsupported.
	self assert: (TSType fromJson: nil) isUnsupported.
	self assert: (self type: '{"k":"unsupported","printed":"[> `Red ]"}') printed equals: '[> `Red ]'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testValueItem
	| i |
	i := self item: '{"kind":"val","name":"answer","printed":"int","type":{"k":"con","name":"int","args":[]}}'.
	self assert: i isValue.
	self assert: i name equals: 'answer'.
	self assert: i printed equals: 'int'.
	self assert: i type isAtom! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testVar
	| t |
	t := self type: '{"k":"var","name":"a"}'.
	self assert: t isVar.
	self assert: t name equals: 'a'.
	self assert: t printString equals: '''a'! !

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:23:39 pm (UTC)'!
testVariablesInReadingOrder
	self assert: (self type: self mapJson) variables asArray equals: #('a' 'b')! !

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
assertDrawsCleanly: aMorph
	"Draw offscreen on a vector canvas; a drawing error would mark the morph as failing."
	| form canvas |
	form := Form extent: aMorph morphExtent + 4 depth: 32.
	canvas := VectorCanvas onForm: form.
	canvas fullDraw: aMorph.
	self deny: aMorph isKnownFailing! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testAtomsDraw
	TSConstructor atomNames do: [ :each | | m |
		m := TSShapeFactory diagramFor: (TSConstructor name: each args: #()).
		self assert: (m isKindOf: TSAtomMorph).
		self assertDrawsCleanly: m ]! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testAtomsHaveDistinctOutlines
	"Greyscale readers tell atoms apart by size and outline, so no two atoms share an extent."
	| extents |
	extents := TSConstructor atomNames collect: [ :each |
		(TSShapeFactory diagramFor: (TSConstructor name: each args: #())) morphExtent ].
	self assert: extents asSet size equals: extents size! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testGhostColoursFollowReadingOrder
	"In ('b -> 'a) the first ghost read gets the first palette colour, whatever its letter."
	| t ctx |
	t := TSArrow label: '' arg: (TSVar name: 'b') res: (TSVar name: 'a').
	ctx := TSShapeContext forType: t.
	self assert: (ctx ghostColorFor: 'b') equals: TSTheme ghostPalette first! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testGhostDraws
	| m |
	m := TSShapeFactory diagramFor: (TSVar name: 'a').
	self assert: (m isKindOf: TSGhostMorph).
	self assertDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testSameGhostSameColour
	| ctx a1 b a2 |
	ctx := TSShapeContext new.
	a1 := TSShapeFactory morphFor: (TSVar name: 'a') in: ctx.
	b := TSShapeFactory morphFor: (TSVar name: 'b') in: ctx.
	a2 := TSShapeFactory morphFor: (TSVar name: 'a') in: ctx.
	self assert: a1 ghostColor equals: a2 ghostColor.
	self deny: a1 ghostColor = b ghostColor! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testShapesUseVectorCanvas
	self assert: (TSShapeFactory diagramFor: (TSVar name: 'a')) requiresVectorCanvas! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testUnsupportedBecomesCrateWithPrintedType
	| m |
	m := TSShapeFactory diagramFor: (TSUnsupported printed: '[> `Red ]').
	self assert: (m isKindOf: TSCrateMorph).
	self assert: m label equals: '[> `Red ]'.
	self assertDrawsCleanly: m! !

!TSBridge methodsFor: 'initialization' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
initialize
	super initialize.
	timeoutSeconds := 10! !

!TSBridge methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
helperPath
	^ helperPath ifNil: [ self class repositoryRoot, '/ocaml/_build/oshapes' ]! !

!TSBridge methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
helperPath: aPathString
	helperPath := aPathString! !

!TSBridge methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
timeoutSeconds
	^ timeoutSeconds! !

!TSBridge methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
timeoutSeconds: anInteger
	timeoutSeconds := anInteger! !

!TSBridge methodsFor: 'checking' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
itemsFor: ocamlSource
	"Type-check ocamlSource with the helper and answer its items. Failures answer a single error item instead of raising."
	| base inFile outFile command process text |
	self helperPath asFileEntry exists ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper was not found at ', self helperPath,
			'. Build it with: make -C ', (self class shellQuote: self class repositoryRoot, '/ocaml')) ].
	base := '/tmp/typeshapes-', Time millisecondClockValue printString, '-', (Random new nextInteger: 1000000000) printString.
	inFile := base, '.ml'.
	outFile := base, '.json'.
	[
		inFile asFileEntry fileContents: ocamlSource.
		command := 'timeout ', timeoutSeconds printString, ' ',
			(self class shellQuote: self helperPath),
			' < ', (self class shellQuote: inFile),
			' > ', (self class shellQuote: outFile), ' 2>&1'.
		process := OSProcess waitForCommand: command.
		text := outFile asFileEntry exists
			ifTrue: [ outFile asFileEntry fileContents ]
			ifFalse: [ '' ] ]
		ensure: [
			{ inFile. outFile } do: [ :each |
				each asFileEntry exists ifTrue: [ each asFileEntry delete ] ] ].
	process exitCode = 124 ifTrue: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper took longer than ', timeoutSeconds printString, ' seconds and was stopped.') ].
	^ self itemsFromJsonText: text exitCode: process exitCode! !

!TSBridge methodsFor: 'checking' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
itemsFromJsonText: aString exitCode: anInteger
	"Answer the items in the helper's JSON output, or a single error item explaining what went wrong."
	| doc |
	doc := [ Json readFrom: aString readStream ]
		on: Error
		do: [ :e | nil ].
	(doc isKindOf: Dictionary) ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper did not answer JSON (exit code ', anInteger printString, '): ', aString) ].
	(doc at: 'version' ifAbsent: [ nil ]) = self class helperVersion ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper speaks JSON version ', (doc at: 'version' ifAbsent: [ nil ]) printString,
			' but this image expects ', self class helperVersion printString, '. Rebuild it with make -C ocaml.') ].
	^ (doc at: 'items' ifAbsent: [ #() ]) collect: [ :each | TSItem fromJson: each ]! !

!TSBridge class methodsFor: 'configuration' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
guessRepositoryRoot
	| package file |
	package := CodePackage named: 'TypeShapes' createIfAbsent: false registerIfNew: false.
	file := package ifNotNil: [ package fullFileName ].
	file ifNil: [ ^ '.' ].
	^ file asFileEntry parent parent pathName! !

!TSBridge class methodsFor: 'configuration' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
helperVersion
	"The JSON version oshapes.ml prints. Keep in sync with its version constant."
	^ 1! !

!TSBridge class methodsFor: 'configuration' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
repositoryRoot
	"Answer the folder of the TypeShapes repository. Unless set, it is found from where the package file lives: <root>/cuis/TypeShapes.pck.st."
	^ RepositoryRoot ifNil: [ self guessRepositoryRoot ]! !

!TSBridge class methodsFor: 'configuration' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
repositoryRoot: aPathString
	RepositoryRoot := aPathString! !

!TSBridge class methodsFor: 'shell' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
shellQuote: aString
	"Answer aString as one single-quoted shell word, with embedded quotes escaped."
	^ '''', (aString copyReplaceAll: '''' with: '''\'''''), ''''! !

!TSField methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setName: aString type: aType isMutable: aBoolean
	name := aString.
	type := aType.
	isMutable := aBoolean! !

!TSField methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isMutable
	^ isMutable! !

!TSField methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
name
	^ name! !

!TSField methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
type
	^ type! !

!TSField class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fromJson: aDictionary
	^ self new
		setName: (aDictionary at: 'name')
		type: (TSType fromJson: (aDictionary at: 'type' ifAbsent: [ nil ]))
		isMutable: (aDictionary at: 'mutable' ifAbsent: [ false ]) == true! !

!TSItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isError
	^ false! !

!TSItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isType
	^ false! !

!TSItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isValue
	^ false! !

!TSItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fromJson: aDictionary
	"Answer the item for one entry of the helper's items list."
	| kind |
	(aDictionary isKindOf: Dictionary) ifFalse: [
		^ TSErrorItem message: 'Unexpected item from the helper: ', aDictionary printString ].
	kind := aDictionary at: 'kind' ifAbsent: [ nil ].
	kind = 'val' ifTrue: [ ^ TSValueItem fromJson: aDictionary ].
	kind = 'type' ifTrue: [ ^ TSTypeItem fromJson: aDictionary ].
	kind = 'error' ifTrue: [ ^ TSErrorItem message: (aDictionary at: 'message' ifAbsent: [ 'Unknown error' ]) ].
	^ TSErrorItem message: 'Unknown item kind from the helper: ', kind printString! !

!TSErrorItem methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setMessage: aString
	message := aString! !

!TSErrorItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
message
	"Answer OCaml's error message, unchanged."
	^ message! !

!TSErrorItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isError
	^ true! !

!TSErrorItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
message: aString
	^ self new setMessage: aString! !

!TSTypeItem methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setName: aString params: paramTypes cases: caseList fields: fieldList alias: aType
	name := aString.
	params := paramTypes asArray.
	cases := caseList.
	fields := fieldList.
	alias := aType! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
alias
	"Answer the type this one abbreviates, or nil."
	^ alias! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
cases
	"Answer the constructors of a variant, or nil."
	^ cases! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fields
	"Answer the fields of a record, or nil."
	^ fields! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
name
	^ name! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
params
	^ params! !

!TSTypeItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
printedHeader
	"Answer the definition's head as OCaml writes it: type 'a tree, type ('a, 'b) pair."
	| ps |
	params isEmpty ifTrue: [ ^ 'type ', name ].
	ps := params collect: [ :each | each printString ].
	ps size = 1 ifTrue: [ ^ 'type ', ps first, ' ', name ].
	^ String streamContents: [ :s |
		s nextPutAll: 'type ('.
		ps do: [ :each | s nextPutAll: each ] separatedBy: [ s nextPutAll: ', ' ].
		s nextPutAll: ') '; nextPutAll: name ]! !

!TSTypeItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isAbstract
	^ cases isNil and: [ fields isNil and: [ alias isNil ] ]! !

!TSTypeItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isAlias
	^ alias notNil! !

!TSTypeItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isRecord
	^ fields notNil! !

!TSTypeItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isType
	^ true! !

!TSTypeItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isVariant
	^ cases notNil! !

!TSTypeItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fromJson: aDictionary
	^ self new
		setName: (aDictionary at: 'name')
		params: ((aDictionary at: 'params' ifAbsent: [ #() ]) collect: [ :each | TSType fromJson: each ])
		cases: ((aDictionary at: 'variant' ifAbsent: [ nil ]) ifNotNil: [ :list | list collect: [ :each | TSVariantCase fromJson: each ] ])
		fields: ((aDictionary at: 'record' ifAbsent: [ nil ]) ifNotNil: [ :list | list collect: [ :each | TSField fromJson: each ] ])
		alias: ((aDictionary at: 'alias' ifAbsent: [ nil ]) ifNotNil: [ :t | TSType fromJson: t ])! !

!TSValueItem methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setName: aString printed: printedString type: aType
	name := aString.
	printed := printedString.
	type := aType! !

!TSValueItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
name
	^ name! !

!TSValueItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
printed
	"Answer OCaml's own printed type, shown next to the shape."
	^ printed! !

!TSValueItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
type
	^ type! !

!TSValueItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isValue
	^ true! !

!TSValueItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fromJson: aDictionary
	^ self new
		setName: (aDictionary at: 'name')
		printed: (aDictionary at: 'printed' ifAbsent: [ '' ])
		type: (TSType fromJson: (aDictionary at: 'type' ifAbsent: [ nil ]))! !

!TSType methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	"Most types hold no ghosts."! !

!TSType methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
variables
	"Answer the names of the type variables (ghosts) in reading order, without repeats."
	| names |
	names := OrderedCollection new.
	self addVariablesTo: names.
	^ names! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isArrow
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isAtom
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isConstructor
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isObject
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isTuple
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isUnsupported
	^ false! !

!TSType methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isVar
	^ false! !

!TSType class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
fromJson: aDictionary
	"Answer the type described by one TYPE node of the helper's JSON. Anything unknown or malformed becomes a crate, so the view never breaks."
	| k |
	(aDictionary isKindOf: Dictionary) ifFalse: [ ^ TSUnsupported printed: aDictionary printString ].
	^ [
		k := aDictionary at: 'k' ifAbsent: [ nil ].
		k = 'var' ifTrue: [ ^ TSVar name: (aDictionary at: 'name') ].
		k = 'arrow' ifTrue: [
			^ TSArrow
				label: (aDictionary at: 'label' ifAbsent: [ '' ])
				arg: (self fromJson: (aDictionary at: 'arg'))
				res: (self fromJson: (aDictionary at: 'res')) ].
		k = 'tuple' ifTrue: [
			^ TSTuple items: ((aDictionary at: 'items') collect: [ :each | self fromJson: each ]) ].
		k = 'con' ifTrue: [
			^ TSConstructor
				name: (aDictionary at: 'name')
				args: ((aDictionary at: 'args') collect: [ :each | self fromJson: each ]) ].
		k = 'object' ifTrue: [
			^ TSObject
				methods: ((aDictionary at: 'methods') collect: [ :m | (m at: 'name') -> (self fromJson: (m at: 'type')) ])
				isOpen: (aDictionary at: 'open' ifAbsent: [ false ]) == true ].
		TSUnsupported printed: (aDictionary at: 'printed' ifAbsent: [ k printString ]) ]
			on: Error
			do: [ :e | TSUnsupported printed: '?' ]! !

!TSArrow methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setLabel: aString arg: argType res: resType
	label := aString.
	arg := argType.
	res := resType! !

!TSArrow methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
arg
	^ arg! !

!TSArrow methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
label
	^ label! !

!TSArrow methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
res
	^ res! !

!TSArrow methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isArrow
	^ true! !

!TSArrow methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isOptional
	^ label notEmpty and: [ label first = $? ]! !

!TSArrow methodsFor: 'machine' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
arguments
	"Answer the type of each socket, flattening currying."
	^ self steps collect: [ :each | each arg ]! !

!TSArrow methodsFor: 'machine' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
result
	"Answer the type of the plug, after all sockets are fed."
	^ self steps last res! !

!TSArrow methodsFor: 'machine' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
steps
	"Answer the arrows of the curried chain, one per socket: a -> b -> c answers two arrows."
	| steps current |
	steps := OrderedCollection new.
	current := self.
	[ current isArrow ] whileTrue: [
		steps add: current.
		current := current res ].
	^ steps! !

!TSArrow methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	arg addVariablesTo: aCollection.
	res addVariablesTo: aCollection! !

!TSArrow methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
hasPhantomResult
	"Answer whether the plug carries a ghost that no socket feeds, as in 'a -> 'b. Such a machine never delivers."
	| fed |
	fed := OrderedCollection new.
	self arguments do: [ :each | each addVariablesTo: fed ].
	^ self result variables anySatisfy: [ :each | (fed includes: each) not ]! !

!TSArrow class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
label: aString arg: argType res: resType
	^ self new setLabel: aString arg: argType res: resType! !

!TSConstructor methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setName: aString args: aCollection
	name := aString.
	args := aCollection asArray! !

!TSConstructor methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
args
	^ args! !

!TSConstructor methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
baseName
	"Answer the name without the Stdlib. prefix: Stdlib.ref is shown as ref."
	^ (name beginsWith: 'Stdlib.')
		ifTrue: [ name copyFrom: 8 to: name size ]
		ifFalse: [ name ]! !

!TSConstructor methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
name
	^ name! !

!TSConstructor methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isAtom
	^ args isEmpty and: [ self class atomNames includes: self baseName ]! !

!TSConstructor methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isConstructor
	^ true! !

!TSConstructor methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	args do: [ :each | each addVariablesTo: aCollection ]! !

!TSConstructor class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
name: aString args: aCollection
	^ self new setName: aString args: aCollection! !

!TSConstructor class methodsFor: 'atoms' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
atomNames
	^ #('int' 'float' 'string' 'bool' 'char' 'unit')! !

!TSObject methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setMethods: aCollectionOfAssociations isOpen: aBoolean
	methods := aCollectionOfAssociations asArray.
	isOpen := aBoolean! !

!TSObject methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isOpen
	"An open object, < m : t; .. >, accepts anything with at least these methods."
	^ isOpen! !

!TSObject methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
methods
	"Answer method name -> type associations, in OCaml's order."
	^ methods! !

!TSObject methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isObject
	^ true! !

!TSObject methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	methods do: [ :each | each value addVariablesTo: aCollection ]! !

!TSObject class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
methods: aCollectionOfAssociations isOpen: aBoolean
	^ self new setMethods: aCollectionOfAssociations isOpen: aBoolean! !

!TSTuple methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setItems: aCollection
	items := aCollection asArray! !

!TSTuple methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
items
	^ items! !

!TSTuple methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isTuple
	^ true! !

!TSTuple methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	items do: [ :each | each addVariablesTo: aCollection ]! !

!TSTuple class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
items: aCollection
	^ self new setItems: aCollection! !

!TSUnsupported methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setPrinted: aString
	printed := aString! !

!TSUnsupported methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
printed
	^ printed! !

!TSUnsupported methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isUnsupported
	^ true! !

!TSUnsupported class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
printed: aString
	^ self new setPrinted: aString! !

!TSVar methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
setName: aString
	name := aString! !

!TSVar methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
name
	^ name! !

!TSVar methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
isVar
	^ true! !

!TSVar methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
addVariablesTo: aCollection
	(aCollection includes: name) ifFalse: [ aCollection add: name ]! !

!TSVar methodsFor: 'printing' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
printOn: aStream
	aStream nextPut: $'; nextPutAll: name! !

!TSVar class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:07 pm (UTC)'!
name: aString
	^ self new setName: aString! !

!TSVariantCase methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setName: aString args: typeList fields: fieldList
	name := aString.
	args := typeList asArray.
	fields := fieldList! !

!TSVariantCase methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
args
	"Answer the types the constructor carries, as in Node of 'a tree * 'a * 'a tree."
	^ args! !

!TSVariantCase methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fields
	"Answer the fields of an inline record, as in Rect of { w : float }, or nil."
	^ fields! !

!TSVariantCase methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
name
	^ name! !

!TSVariantCase methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
hasRecord
	^ fields notNil! !

!TSVariantCase class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
fromJson: aDictionary
	^ self new
		setName: (aDictionary at: 'name')
		args: ((aDictionary at: 'args' ifAbsent: [ #() ]) collect: [ :each | TSType fromJson: each ])
		fields: ((aDictionary at: 'record' ifAbsent: [ nil ]) ifNotNil: [ :list | list collect: [ :each | TSField fromJson: each ] ])! !

!TSShapeContext methodsFor: 'initialization' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
initialize
	super initialize.
	ghostColors := OrderedDictionary new! !

!TSShapeContext methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
ghostColorFor: aName
	"Same name, same colour, within this diagram."
	^ ghostColors at: aName ifAbsentPut: [
		| palette |
		palette := TSTheme ghostPalette.
		palette at: ghostColors size \\ palette size + 1 ]! !

!TSShapeContext methodsFor: 'ghosts' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
registerGhosts: names
	names do: [ :each | self ghostColorFor: each ]! !

!TSShapeContext methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
recursiveName
	"Answer the name of the type being defined, whose own references are drawn as a recursion marker."
	^ recursiveName! !

!TSShapeContext methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
recursiveName: aString
	recursiveName := aString! !

!TSShapeContext class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
forType: aType
	"Answer a context whose ghost colours follow aType's reading order."
	^ self new registerGhosts: aType variables; yourself! !

!TSShapeFactory class methodsFor: 'shapes' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
diagramFor: aType
	"Answer the morph for a whole type, with ghost colours assigned in reading order."
	^ self morphFor: aType in: (TSShapeContext forType: aType)! !

!TSShapeFactory class methodsFor: 'shapes' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
morphFor: aType in: aContext
	aType isVar ifTrue: [ ^ TSGhostMorph type: aType context: aContext ].
	aType isAtom ifTrue: [ ^ TSAtomMorph type: aType context: aContext ].
	^ TSCrateMorph type: aType context: aContext! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
atomColorFor: atomName
	"Colours from docs/design-language.md."
	atomName = 'int' ifTrue: [ ^ self hex: 'F28C28' ].
	atomName = 'float' ifTrue: [ ^ self hex: '2BB3A3' ].
	atomName = 'string' ifTrue: [ ^ self hex: '7BC043' ].
	atomName = 'bool' ifTrue: [ ^ self hex: '9B5DE5' ].
	atomName = 'char' ifTrue: [ ^ self hex: 'F5D547' ].
	^ self hex: 'C9C5BA'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
background
	"Night blue."
	^ self hex: '1B1F3B'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
crateColor
	^ self hex: '6B4F2A'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
darkInk
	"Text and details drawn on top of light shapes."
	^ self hex: '1B1F3B'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
ghostPalette
	"Ghost colours, given out in reading order within one diagram. Saturated so neighbouring ghosts contrast; drawn translucent so they still read as ghosts."
	^ #('6EC6FF' 'FF5CC8' 'C6FF4D' 'FF8A5C' 'B58CFF' '4DFFD2') collect: [ :each | self hex: each ]! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
hex: aString
	"Answer the colour for a hex string like 'F28C28'."
	^ Color
		r: (Integer readFrom: (aString copyFrom: 1 to: 2) readStream base: 16)
		g: (Integer readFrom: (aString copyFrom: 3 to: 4) readStream base: 16)
		b: (Integer readFrom: (aString copyFrom: 5 to: 6) readStream base: 16)
		range: 255! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
ink
	"Light text on the night background."
	^ self hex: 'EDEDED'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
sparkColor
	^ self hex: 'FF3B30'! !

!TSTheme class methodsFor: 'fonts' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
codeFont
	"Monospaced font for OCaml text."
	^ (FontFamily familyName: 'JetBrains Mono NL' pointSize: 11)
		ifNil: [ FontFamily defaultFamilyAndPointSize ]! !

!TSTheme class methodsFor: 'fonts' stamp: ' 26/Nov/2026, 10:34:53 pm (UTC)'!
ghostFont
	"Large bold letters, readable through the ghost's see-through body."
	^ (FontFamily familyName: 'DejaVu Sans' pointSize: 15)
		ifNil: [ FontFamily defaultFamilyAndPointSize ]
		ifNotNil: [ :f | f bold ]! !

!TSTheme class methodsFor: 'fonts' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
labelFont
	"Font for letters and labels drawn on shapes."
	^ (FontFamily familyName: 'DejaVu Sans' pointSize: 11)
		ifNil: [ FontFamily defaultFamilyAndPointSize ]! !
