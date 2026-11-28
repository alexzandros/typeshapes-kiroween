'From Cuis7.9 [latest update: #8340] on 27 November 2026 at 7:24:40 pm'!
'Description TypeShapes draws OCaml''s inferred types as shapes. It runs the oshapes helper (ocaml/ in the repository) through OSProcess and reads its JSON.'!
!provides: 'TypeShapes' '0.0.0'!
!requires: 'OSProcess' '0.0.0' '*.*.*'!
!requires: 'JSON' '0.0.0' '*.*.*'!
SystemOrganization addCategory: #'TypeShapes-Model'!
SystemOrganization addCategory: #'TypeShapes-Bridge'!
SystemOrganization addCategory: #'TypeShapes-Morphs'!
SystemOrganization addCategory: #'TypeShapes-UI'!
SystemOrganization addCategory: #'TypeShapes-Tests'!


!classDefinition: #TSWorkbench category: #'TypeShapes-UI'!
TextModel subclass: #TSWorkbench
	instanceVariableNames: 'items status isChecking'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-UI'!
!classDefinition: 'TSWorkbench class' category: #'TypeShapes-UI'!
TSWorkbench class
	instanceVariableNames: ''!

!classDefinition: #TSLegendMorph category: #'TypeShapes-UI'!
LinearLayoutMorph subclass: #TSLegendMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-UI'!
!classDefinition: 'TSLegendMorph class' category: #'TypeShapes-UI'!
TSLegendMorph class
	instanceVariableNames: ''!

!classDefinition: #TSResultRowMorph category: #'TypeShapes-UI'!
LinearLayoutMorph subclass: #TSResultRowMorph
	instanceVariableNames: 'item'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-UI'!
!classDefinition: 'TSResultRowMorph class' category: #'TypeShapes-UI'!
TSResultRowMorph class
	instanceVariableNames: ''!

!classDefinition: #TSWorkbenchWindow category: #'TypeShapes-UI'!
SystemWindow subclass: #TSWorkbenchWindow
	instanceVariableNames: 'codePane resultsPane resultsColumn statusLabel'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-UI'!
!classDefinition: 'TSWorkbenchWindow class' category: #'TypeShapes-UI'!
TSWorkbenchWindow class
	instanceVariableNames: ''!

!classDefinition: #TSShapeMorph category: #'TypeShapes-Morphs'!
BoxMorph subclass: #TSShapeMorph
	instanceVariableNames: 'type context isHole'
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

!classDefinition: #TSCardMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSCardMorph
	instanceVariableNames: 'header orBars chips'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSCardMorph class' category: #'TypeShapes-Morphs'!
TSCardMorph class
	instanceVariableNames: ''!

!classDefinition: #TSClashMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSClashMorph
	instanceVariableNames: 'sparkX slots'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSClashMorph class' category: #'TypeShapes-Morphs'!
TSClashMorph class
	instanceVariableNames: ''!

!classDefinition: #TSContainerMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSContainerMorph
	instanceVariableNames: 'content cells'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSContainerMorph class' category: #'TypeShapes-Morphs'!
TSContainerMorph class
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

!classDefinition: #TSDeckSheetMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSDeckSheetMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSDeckSheetMorph class' category: #'TypeShapes-Morphs'!
TSDeckSheetMorph class
	instanceVariableNames: ''!

!classDefinition: #TSDrawersMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSDrawersMorph
	instanceVariableNames: 'drawers'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSDrawersMorph class' category: #'TypeShapes-Morphs'!
TSDrawersMorph class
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

!classDefinition: #TSMachineMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSMachineMorph
	instanceVariableNames: 'bodyRight seams middle sockets plug'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSMachineMorph class' category: #'TypeShapes-Morphs'!
TSMachineMorph class
	instanceVariableNames: ''!

!classDefinition: #TSPuppetMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSPuppetMorph
	instanceVariableNames: 'buttons panelRight'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSPuppetMorph class' category: #'TypeShapes-Morphs'!
TSPuppetMorph class
	instanceVariableNames: ''!

!classDefinition: #TSRecursionMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSRecursionMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSRecursionMorph class' category: #'TypeShapes-Morphs'!
TSRecursionMorph class
	instanceVariableNames: ''!

!classDefinition: #TSSocketMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSSocketMorph
	instanceVariableNames: 'label inner'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSSocketMorph class' category: #'TypeShapes-Morphs'!
TSSocketMorph class
	instanceVariableNames: ''!

!classDefinition: #TSSparkMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSSparkMorph
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSSparkMorph class' category: #'TypeShapes-Morphs'!
TSSparkMorph class
	instanceVariableNames: ''!

!classDefinition: #TSTrayMorph category: #'TypeShapes-Morphs'!
TSShapeMorph subclass: #TSTrayMorph
	instanceVariableNames: 'separators'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Morphs'!
!classDefinition: 'TSTrayMorph class' category: #'TypeShapes-Morphs'!
TSTrayMorph class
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

!classDefinition: #TSMethodSetPropertyTest category: #'TypeShapes-Tests'!
TestCase subclass: #TSMethodSetPropertyTest
	instanceVariableNames: 'random'
	classVariableNames: 'Seed'
	poolDictionaries: ''
	category: 'TypeShapes-Tests'!
!classDefinition: 'TSMethodSetPropertyTest class' category: #'TypeShapes-Tests'!
TSMethodSetPropertyTest class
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

!classDefinition: #TSWorkbenchTest category: #'TypeShapes-Tests'!
TestCase subclass: #TSWorkbenchTest
	instanceVariableNames: 'window'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TypeShapes-Tests'!
!classDefinition: 'TSWorkbenchTest class' category: #'TypeShapes-Tests'!
TSWorkbenchTest class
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
	instanceVariableNames: 'message got expected'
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
	instanceVariableNames: 'ghostColors recursiveName rootType'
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


!TSWorkbench methodsFor: 'initialization' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
initialize
	super initialize.
	items := #().
	isChecking := false.
	status := 'Type OCaml and press Check.'.
	self contents: self class defaultCode! !

!TSWorkbench methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
items
	"The results of the last check, in source order."
	^ items! !

!TSWorkbench methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
status
	^ status! !

!TSWorkbench methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
summary
	"Like: 4 values, 1 type, 1 error."
	| parts |
	parts := OrderedCollection new.
	{ 'value' -> #isValue. 'type' -> #isType. 'error' -> #isError } do: [ :each | | n |
		n := items count: [ :i | i perform: each value ].
		n > 0 ifTrue: [ parts add: n printString, ' ', each key, (n = 1 ifTrue: [ '' ] ifFalse: [ 's' ]) ] ].
	parts isEmpty ifTrue: [ ^ 'Nothing to show.' ].
	^ String streamContents: [ :s | parts do: [ :each | s nextPutAll: each ] separatedBy: [ s nextPutAll: ', ' ] ]! !

!TSWorkbench methodsFor: 'testing' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
isChecking
	^ isChecking == true! !

!TSWorkbench methodsFor: 'checking' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
check
	"Ask OCaml for the types in a background process, so Morphic keeps running, then show them from the UI process."
	| code |
	self isChecking ifTrue: [ ^ self ].
	isChecking := true.
	self setStatus: 'Asking OCaml...'.
	code := self actualContents asString.
	[ | result |
		result := [ TSBridge new itemsFor: code ]
			on: Error
			do: [ :e | Array with: (TSErrorItem message: 'Checking failed: ', e messageText) ].
		UISupervisor whenUIinSafeState: [ self showItems: result ] ]
			forkAt: Processor userBackgroundPriority! !

!TSWorkbench methodsFor: 'checking' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
checkNow
	"Check in the calling process and answer the items. For tests and scripts."
	self showItems: (TSBridge new itemsFor: self actualContents asString).
	^ items! !

!TSWorkbench methodsFor: 'private' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
setStatus: aString
	status := aString.
	self triggerEvent: #statusChanged! !

!TSWorkbench methodsFor: 'private' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
showItems: aCollection
	items := aCollection.
	isChecking := false.
	self setStatus: self summary.
	self triggerEvent: #itemsChanged! !

!TSWorkbench methodsFor: 'examples' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
exampleFiles
	"The .ml files in ocaml/examples, by name."
	| dir |
	dir := (TSBridge repositoryRoot, '/ocaml/examples') asDirectoryEntry.
	dir exists ifFalse: [ ^ #() ].
	^ (dir files select: [ :each | each name endsWith: '.ml' ]) asSortedCollection: [ :a :b | a name <= b name ]! !

!TSWorkbench methodsFor: 'examples' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
loadExample: aFileEntry
	self contents: aFileEntry fileContents.
	self check! !

!TSWorkbench class methodsFor: 'examples' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
defaultCode
	^ '(* Type OCaml here and press Check. Each line becomes a shape. *)

let twice f x = f (f x);;
let shout s = String.uppercase_ascii s ^ "!!";;
let talk thing = thing#speak;;
let bad = 1 + "2";;
'! !

!TSWorkbench class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:43:58 pm (UTC)'!
open
	"TSWorkbench open"
	^ TSWorkbenchWindow open: self new label: 'TypeShapes: OCaml types as shapes'! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
add: aMorph to: aColumn
	aMorph layoutSpec: (LayoutSpec keepMorphExtent offAxisEdgeWeight: 0).
	aColumn addMorph: aMorph! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
addLeft: aMorph
	aMorph layoutSpec: (LayoutSpec keepMorphExtent offAxisEdgeWeight: 0).
	self addMorph: aMorph! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 8:36:28 pm (UTC)'!
build
	"One titled section per part of the design language, three entries to a row. gap: spaces items; padding: is the margin (separation: would set both)."
	self color: TSTheme background; gap: 14; padding: 18.
	self axisEdgeWeight: 0.
	self class sections do: [ :section | | entries |
		self addLeft: (self label: section key font: TSTheme ghostFont color: (TSTheme atomColorFor: 'int')).
		entries := section value.
		1 to: entries size by: 3 do: [ :start | | row |
			row := LinearLayoutMorph newRow.
			row color: Color transparent; gap: 36; padding: 0.
			row axisEdgeWeight: 0.
			start to: (start + 2 min: entries size) do: [ :i | row addMorph: (self entryFor: (entries at: i)) ].
			row morphExtent: row minimumExtent.
			self addLeft: row ] ].
	self morphExtent: self minimumExtent! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
diagramFor: aTypeOrItem
	(aTypeOrItem isKindOf: TSItem) ifTrue: [ ^ TSShapeFactory diagramForItem: aTypeOrItem ].
	^ TSShapeFactory diagramFor: aTypeOrItem! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 8:36:28 pm (UTC)'!
entryFor: anEntry
	"Term, sample shape, the OCaml it comes from, and what it means in plain words."
	| column |
	column := LinearLayoutMorph newColumn.
	column color: Color transparent; gap: 5; padding: 0.
	column axisEdgeWeight: 0.
	column layoutSpec: (LayoutSpec keepMorphExtent offAxisEdgeWeight: 0).
	self add: (self label: (anEntry at: 1) font: TSTheme codeFont color: TSTheme ink) to: column.
	self add: (self diagramFor: (anEntry at: 4)) to: column.
	self add: (self label: (anEntry at: 2) font: TSTheme smallFont color: (TSTheme hex: '6EC6FF')) to: column.
	(self wrap: (anEntry at: 3) width: 34) do: [ :line |
		self add: (self label: line font: TSTheme smallFont color: (TSTheme ink alpha: 0.8)) to: column ].
	column morphExtent: column minimumExtent.
	^ column! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
label: aString font: aFont color: aColor
	| label |
	label := LabelMorph contents: aString font: aFont emphasis: 0.
	label color: aColor.
	^ label! !

!TSLegendMorph methodsFor: 'building' stamp: ' 27/Nov/2026, 7:45:17 pm (UTC)'!
wrap: aString width: maxChars
	"Split on spaces into lines of at most maxChars characters."
	| lines current |
	lines := OrderedCollection new.
	current := ''.
	aString substrings do: [ :word |
		(current notEmpty and: [ current size + 1 + word size > maxChars ])
			ifTrue: [ lines add: current. current := word ]
			ifFalse: [ current := current isEmpty ifTrue: [ word ] ifFalse: [ current, ' ', word ] ] ].
	current notEmpty ifTrue: [ lines add: current ].
	^ lines! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
case: aName args: types
	^ TSVariantCase new setName: aName args: types fields: nil! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
con: aName
	^ TSConstructor name: aName args: #()! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
con: aName of: types
	^ TSConstructor name: aName args: types! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
field: aName type: aType mutable: aBoolean
	^ TSField new setName: aName type: aType isMutable: aBoolean! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
from: argType to: resType
	^ TSArrow label: '' arg: argType res: resType! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
type: aName params: params cases: cases fields: fields
	^ TSTypeItem new setName: aName params: params cases: cases fields: fields alias: nil! !

!TSLegendMorph class methodsFor: 'samples' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
var: aName
	^ TSVar name: aName! !

!TSLegendMorph class methodsFor: 'content' stamp: ' 27/Nov/2026, 7:15:19 pm (UTC)'!
sections
	"Section title -> entries. Each entry: term, OCaml text, plain meaning, and a type or item to draw. Matches docs/design-language.md."
	| int float string a b |
	int := self con: 'int'. float := self con: 'float'. string := self con: 'string'.
	a := self var: 'a'. b := self var: 'b'.
	^ {
	'Atoms: the base types' -> {
		{ 'int'. '42'. 'A whole number.'. int }.
		{ 'float'. '3.14'. 'A decimal number.'. float }.
		{ 'string'. '"hi"'. 'Text.'. string }.
		{ 'bool'. 'true'. 'Yes or no.'. self con: 'bool' }.
		{ 'char'. '''k'''. 'One character.'. self con: 'char' }.
		{ 'unit'. '()'. 'Nothing useful: what an action gives back.'. self con: 'unit' } }.
	'Machines: functions' -> {
		{ 'machine, socket, plug'. 'string -> int'. 'Holes on the left are sockets: what goes in. The solid shape on the right is the plug: what comes out.'. self from: string to: int }.
		{ 'curried machine'. 'int -> int -> int'. 'Feed one socket and you get back a smaller machine.'. self from: int to: (self from: int to: int) }.
		{ 'machine in a socket'. '(int -> int) -> int'. 'A function that takes a function.'. self from: (self from: int to: int) to: int }.
		{ 'labels'. '?sep:string -> words:string -> string'. 'Named arguments. A dashed socket may be left empty.'. TSArrow label: '?sep' arg: (self con: 'option' of: { string }) res: (TSArrow label: 'words' arg: string res: string) }.
		{ 'never delivers'. '''a -> ''b'. 'A hollow plug: nothing feeds that ghost, so nothing ever comes out.'. self from: a to: b } }.
	'Ghosts: generic code' -> {
		{ 'ghost'. '''a -> ''a'. 'Takes any shape, but every copy of one ghost takes the same shape.'. self from: a to: a }.
		{ 'two ghosts'. '''a * ''b -> ''a'. 'Different letters, different colours: they may be different shapes.'. self from: (TSTuple items: { a. b }) to: a } }.
	'Trays and containers' -> {
		{ 'tray'. 'int * string'. 'This AND that, carried together.'. TSTuple items: { int. string } }.
		{ 'list'. 'int list'. 'A deck: any number of these.'. self con: 'list' of: { int } }.
		{ 'array'. 'float array'. 'A row of cells.'. self con: 'array' of: { float } }.
		{ 'option'. 'string option'. 'Maybe: the shape, or none.'. self con: 'option' of: { string } }.
		{ 'ref'. 'int ref'. 'A box with a lid: what is inside can change.'. self con: 'ref' of: { int } }.
		{ 'other containers'. '(string, int) Hashtbl.t'. 'One window per type parameter.'. self con: 'Hashtbl.t' of: { string. int } } }.
	'Cards: your own types' -> {
		{ 'variant card'. 'type suit = Hearts | Spades'. 'Exactly one row is ever filled.'. self type: 'suit' params: #() cases: { self case: 'Hearts' args: #(). self case: 'Spades' args: #() } fields: nil }.
		{ 'record card, drawers'. 'type person = { name : string; mutable age : int }'. 'Labelled drawers. A wavy drawer with a key can change.'. self type: 'person' params: #() cases: nil fields: { self field: 'name' type: string mutable: false. self field: 'age' type: int mutable: true } }.
		{ 'recursion'. 'type ''a tree = Leaf | Node of ''a tree * ''a * ''a tree'. 'A small marker where the type contains itself.'. self type: 'tree' params: { a } cases: { self case: 'Leaf' args: #(). self case: 'Node' args: { self con: 'tree' of: { a }. a. self con: 'tree' of: { a } } } fields: nil } }.
	'Puppets: objects' -> {
		{ 'sealed puppet'. '< speak : string >'. 'Exactly these buttons.'. TSObject methods: { 'speak' -> string } isOpen: false }.
		{ 'open puppet'. '< speak : ''a; .. >'. 'Anything with at least these buttons fits: duck typing, checked before the program runs.'. TSObject methods: { 'speak' -> a } isOpen: true } }.
	'When shapes do not fit' -> {
		{ 'spark'. '1 + "2"'. 'OCaml found one shape where another was needed.'. TSErrorItem new setMessage: '' got: string expected: int }.
		{ 'crate'. '[> `Red ]'. 'A type TypeShapes does not open. OCaml''s text is on the lid.'. TSUnsupported printed: '[> `Red ]' } } }! !

!TSLegendMorph class methodsFor: 'instance creation' stamp: ' 27/Nov/2026, 7:16:18 pm (UTC)'!
built
	"A legend with all its entries."
	^ self newColumn build; yourself! !

!TSLegendMorph class methodsFor: 'instance creation' stamp: ' 27/Nov/2026, 8:39:06 pm (UTC)'!
open
	"TSLegendMorph open"
	^ self window openInWorld; yourself! !

!TSLegendMorph class methodsFor: 'instance creation' stamp: ' 27/Nov/2026, 8:39:06 pm (UTC)'!
window
	"A window holding the legend in a scroll pane, not yet opened."
	| window pane legend |
	legend := self built.
	pane := PluggableScrollPane new.
	pane color: TSTheme background.
	pane scroller: legend.
	window := SystemWindow new.
	window setLabel: 'TypeShapes legend'.
	window layoutMorph addMorph: pane proportionalHeight: 1.
	window morphExtent: (legend morphExtent x + 40) @ 900.
	pane setScrollDeltas.
	^ window! !

!TSResultRowMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
item
	^ item! !

!TSResultRowMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 11:46:34 pm (UTC)'!
addLeft: aMorph
	aMorph layoutSpec: (LayoutSpec keepMorphExtent offAxisEdgeWeight: 0).
	self addMorph: aMorph! !

!TSResultRowMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
caption
	item isValue ifTrue: [ ^ self label: item name, ' : ', item printed font: TSTheme codeFont color: TSTheme ink ].
	item isType ifTrue: [ ^ self label: item printedHeader font: TSTheme codeFont color: TSTheme ink ].
	^ self
		label: (item hasClash ifTrue: [ 'These shapes do not fit:' ] ifFalse: [ 'OCaml could not read this:' ])
		font: TSTheme codeFont
		color: (TSTheme hex: 'FF8A80')! !

!TSResultRowMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
diagram
	"A drawing problem in one row must not stop the others."
	^ [ TSShapeFactory diagramForItem: item ]
		on: Error
		do: [ :e | TSCrateMorph label: 'could not draw: ', e messageText context: nil ]! !

!TSResultRowMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
label: aString font: aFont color: aColor
	| label |
	label := LabelMorph contents: aString font: aFont emphasis: 0.
	label color: aColor.
	^ label! !

!TSResultRowMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 11:46:34 pm (UTC)'!
setItem: anItem
	"A caption with OCaml's own text, the diagram, and for errors OCaml's message unchanged. Everything left-aligned, like code."
	item := anItem.
	self color: Color transparent; separation: 6; padding: 10.
	self axisEdgeWeight: 0.
	self addLeft: self caption.
	self addLeft: self diagram.
	item isError ifTrue: [
		item message lines do: [ :line |
			line isEmpty ifFalse: [ self addLeft: (self label: line font: TSTheme smallFont color: (TSTheme ink alpha: 0.85)) ] ] ]! !

!TSResultRowMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
drawOn: aCanvas
	super drawOn: aCanvas.
	aCanvas line: 0 @ (self morphExtent y - 1) to: self morphExtent x @ (self morphExtent y - 1) width: 1 color: (TSTheme frameColor alpha: 0.35)! !

!TSResultRowMorph class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
item: anItem
	^ self newColumn setItem: anItem! !

!TSWorkbenchWindow methodsFor: 'GUI building' stamp: ' 27/Nov/2026, 8:37:29 pm (UTC)'!
buildMorphicWindow
	| buttons |
	codePane := TextModelMorph withModel: model.
	codePane askBeforeDiscardingEdits: false.
	statusLabel := LabelMorph contents: model status font: TSTheme codeFont emphasis: 0.
	buttons := LinearLayoutMorph newRow.
	buttons
		color: self windowColor;
		gap: 6;
		padding: 6;
		doAdoptWidgetsColor.
	{ 'Check' -> #check. 'Examples' -> #openExamplesMenu. 'Legend' -> #openLegend } do: [ :each | | button |
		button := PluggableButtonMorph model: self action: each value label: each key.
		button layoutSpec: (LayoutSpec fixedWidth: 100 proportionalHeight: 1).
		buttons addMorph: button ].
	buttons addMorph: statusLabel.
	statusLabel layoutSpec: (LayoutSpec proportionalWidth: 1 fixedHeight: statusLabel morphExtent y offAxisEdgeWeight: 0.5).
	resultsColumn := LinearLayoutMorph newColumn.
	resultsColumn color: TSTheme background; gap: 0; padding: 6.
	resultsColumn axisEdgeWeight: 0.
	resultsPane := PluggableScrollPane new.
	resultsPane color: TSTheme background.
	resultsPane scroller: resultsColumn.
	self layoutMorph
		addMorph: buttons fixedHeight: self defaultButtonPaneHeight + 4;
		addMorph: codePane proportionalHeight: 0.3;
		addAdjusterAndMorph: resultsPane proportionalHeight: 0.7.
	model when: #itemsChanged send: #refreshResults to: self.
	model when: #statusChanged send: #refreshStatus to: self.
	self morphExtent: 1000 @ 900.
	self refreshResults! !

!TSWorkbenchWindow methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:48:14 pm (UTC)'!
resultRows
	"In display order, top first. submorphs runs front to back, the reverse of the order rows were added."
	^ (resultsColumn submorphs select: [ :each | each isKindOf: TSResultRowMorph ]) reversed! !

!TSWorkbenchWindow methodsFor: 'actions' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
check
	model check! !

!TSWorkbenchWindow methodsFor: 'actions' stamp: ' 26/Nov/2026, 11:49:11 pm (UTC)'!
openExamplesMenu
	"Pop up at the hand of the world this window is in, which also works when called from a script."
	| menu |
	menu := MenuMorph new.
	menu addTitle: 'Examples'.
	model exampleFiles do: [ :each |
		menu add: each name target: model action: #loadExample: argument: each ].
	menu popUpInWorld: (self world ifNil: [ UISupervisor ui ])! !

!TSWorkbenchWindow methodsFor: 'actions' stamp: ' 27/Nov/2026, 8:03:08 pm (UTC)'!
openLegend
	^ TSLegendMorph open! !

!TSWorkbenchWindow methodsFor: 'updating' stamp: ' 26/Nov/2026, 11:47:24 pm (UTC)'!
fitResultsColumn
	"At least as wide as the pane, so row dividers run across it; as tall as its rows, so it scrolls. A little narrower than the pane so no horizontal scrollbar appears for nothing."
	resultsColumn morphExtent: (resultsColumn minimumExtent x max: resultsPane viewableWidth - 6) @ resultsColumn minimumExtent y.
	resultsPane setScrollDeltas! !

!TSWorkbenchWindow methodsFor: 'updating' stamp: ' 26/Nov/2026, 11:46:34 pm (UTC)'!
refreshResults
	"One full-width row per item, in source order."
	resultsColumn removeAllMorphs.
	model items isEmpty
		ifTrue: [ | hint |
			hint := LabelMorph contents: 'Press Check to see the shapes of your code.' font: TSTheme codeFont emphasis: 0.
			hint color: TSTheme ink.
			hint layoutSpec: (LayoutSpec keepMorphExtent offAxisEdgeWeight: 0).
			resultsColumn addMorph: hint ]
		ifFalse: [
			model items do: [ :each | | row |
				row := TSResultRowMorph item: each.
				row layoutSpec: (LayoutSpec proportionalWidth: 1 fixedHeight: row minimumExtent y offAxisEdgeWeight: 0).
				resultsColumn addMorph: row ] ].
	self fitResultsColumn! !

!TSWorkbenchWindow methodsFor: 'updating' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
refreshStatus
	statusLabel contents: model status! !

!TSWorkbenchWindow methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
windowColor
	"Pumpkin."
	^ TSTheme hex: 'F28C28'! !

!TSWorkbenchWindow methodsFor: 'open/close' stamp: ' 26/Nov/2026, 11:44:32 pm (UTC)'!
delete
	model ifNotNil: [ model removeActionsWithReceiver: self ].
	super delete! !

!TSWorkbenchWindow methodsFor: 'geometry' stamp: ' 27/Nov/2026, 8:36:28 pm (UTC)'!
extentChanged: oldExtent
	"Keep the results column as wide as the pane when the window is resized. The pane gets its new size during the next layout, so refit after it."
	super extentChanged: oldExtent.
	resultsColumn ifNotNil: [
		UISupervisor whenUIinSafeState: [ self fitResultsColumn ] ]! !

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

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawDashedFrom: start to: end on: aCanvas color: aColor width: w
	"A dashed straight line: 4 drawn, 3 skipped."
	| length direction position |
	length := start dist: end.
	length = 0 ifTrue: [ ^ self ].
	direction := (end - start) / length.
	position := 0.
	[ position < length ] whileTrue: [
		aCanvas
			line: start + (direction * position)
			to: start + (direction * ((position + 4) min: length))
			width: w
			color: aColor.
		position := position + 7 ]! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawDashedRect: r on: aCanvas color: aColor width: w
	self drawDashedFrom: r topLeft to: r topRight on: aCanvas color: aColor width: w.
	self drawDashedFrom: r topRight to: r bottomRight on: aCanvas color: aColor width: w.
	self drawDashedFrom: r bottomRight to: r bottomLeft on: aCanvas color: aColor width: w.
	self drawDashedFrom: r bottomLeft to: r topLeft on: aCanvas color: aColor width: w! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
drawDetailsOn: aCanvas
	"Letters, eyes, planks: anything drawn on top of the outline."! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawOn: aCanvas
	"A hole keeps the silhouette but is dark inside, rimmed in the shape's colour."
	aCanvas
		strokeWidth: (self isHole ifTrue: [ self strokeWidth max: 2.5 ] ifFalse: [ self strokeWidth ])
		color: (self isHole ifTrue: [ self holeRimColor ] ifFalse: [ self strokeColor ])
		fillColor: (self isHole ifTrue: [ TSTheme holeColor ] ifFalse: [ self fillColor ])
		do: [ self silhouetteOn: aCanvas in: self shapeRect ].
	self drawDetailsOn: aCanvas! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawPanel: r on: aCanvas fill: fillColor radius: radius
	aCanvas
		strokeWidth: 1.5
		color: TSTheme frameColor
		fillColor: fillColor
		do: [ aCanvas roundRectangleMinX: r left maxX: r right minY: r top maxY: r bottom rx: radius ry: radius ]! !

!TSShapeMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawString: aString at: aPoint on: aCanvas font: aFont color: aColor
	aCanvas drawString: aString at: aPoint font: aFont color: aColor! !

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

!TSShapeMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
beHole
	isHole := true.
	self redrawNeeded! !

!TSShapeMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
canBeHole
	"Leaf shapes can be drawn as a hole cut in their own silhouette."
	^ false! !

!TSShapeMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
holeRimColor
	^ self fillColor alpha: 1! !

!TSShapeMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
isHole
	^ isHole == true! !

!TSShapeMorph methodsFor: 'parts' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
place: aMorph at: aPoint
	aMorph morphPosition: aPoint.
	self addMorph: aMorph.
	^ aMorph! !

!TSShapeMorph methodsFor: 'parts' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
shapeFor: aType
	^ TSShapeFactory morphFor: aType in: context! !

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

!TSAtomMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
canBeHole
	^ true! !

!TSAtomMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
holeRimColor
	^ TSTheme atomColorFor: self atomName! !

!TSCardMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
layoutShape
	"The definition of a named type. A variant has one row per constructor with or bars between them; a record has drawers."
	| pad font headerH y maxW |
	self removeAllMorphs.
	pad := 10.
	font := TSTheme codeFont.
	header := type printedHeader.
	headerH := font lineSpacing ceiling + 10.
	y := headerH + pad.
	maxW := (font widthOfString: header) ceiling + (2 * pad).
	orBars := OrderedCollection new.
	chips := OrderedCollection new.
	type isVariant ifTrue: [
		type cases withIndexDo: [ :each :i | | chipW payload rowH |
			chipW := (font widthOfString: each name) ceiling + 18.
			payload := self payloadFor: each.
			rowH := payload ifNil: [ 24 ] ifNotNil: [ payload morphExtent y max: 24 ].
			chips add: each name -> ((pad @ (y + ((rowH - 24) / 2)) rounded) extent: chipW @ 24).
			payload ifNotNil: [
				self place: payload at: (pad + chipW + 10) @ y.
				maxW := maxW max: pad + chipW + 10 + payload morphExtent x + pad ].
			maxW := maxW max: pad + chipW + pad.
			y := y + rowH.
			i < type cases size ifTrue: [
				orBars add: y + 11.
				y := y + 22 ] ] ].
	type isRecord ifTrue: [ | drawers |
		drawers := self place: (TSDrawersMorph type: type fields context: context) at: pad @ y.
		maxW := maxW max: drawers morphExtent x + (2 * pad).
		y := y + drawers morphExtent y ].
	type isAlias ifTrue: [ | s |
		s := self place: (self shapeFor: type alias) at: pad @ y.
		maxW := maxW max: s morphExtent x + (2 * pad).
		y := y + s morphExtent y ].
	type isAbstract ifTrue: [ | s |
		s := self place: (TSCrateMorph label: 'abstract' context: context) at: pad @ y.
		maxW := maxW max: s morphExtent x + (2 * pad).
		y := y + s morphExtent y ].
	self morphExtent: maxW ceiling @ (y + pad) ceiling! !

!TSCardMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
payloadFor: aCase
	"What a constructor carries: nothing, one shape, a tray of shapes, or drawers for an inline record."
	aCase hasRecord ifTrue: [ ^ TSDrawersMorph type: aCase fields context: context ].
	aCase args isEmpty ifTrue: [ ^ nil ].
	aCase args size = 1 ifTrue: [ ^ self shapeFor: aCase args first ].
	^ self shapeFor: (TSTuple items: aCase args)! !

!TSCardMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
drawOn: aCanvas
	| r font headerH |
	font := TSTheme codeFont.
	headerH := font lineSpacing ceiling + 10.
	r := 1 @ 1 corner: self morphExtent - 1.
	aCanvas strokeWidth: 2 color: TSTheme frameColor fillColor: TSTheme cardColor do: [
		aCanvas roundRectangleMinX: r left maxX: r right minY: r top maxY: r bottom rx: 8 ry: 8 ].
	aCanvas strokeWidth: 0 color: Color transparent fillColor: (TSTheme frameColor alpha: 0.3) do: [
		aCanvas roundTopRectangleMinX: r left + 1 maxX: r right - 1 minY: r top + 1 maxY: r top + headerH rx: 7 ry: 7 ].
	self drawString: header at: 10 @ (r top + 5) on: aCanvas font: font color: TSTheme ink.
	orBars do: [ :by | | textW mid |
		textW := (TSTheme smallFont widthOfString: 'or') + 12.
		mid := self morphExtent x / 2.
		aCanvas line: 10 @ by to: (mid - (textW / 2)) @ by width: 1.5 color: TSTheme frameColor.
		aCanvas line: (mid + (textW / 2)) @ by to: (self morphExtent x - 10) @ by width: 1.5 color: TSTheme frameColor.
		self drawCentered: 'or' on: aCanvas font: TSTheme smallFont color: TSTheme frameColor in: ((mid - (textW / 2)) @ (by - 8) corner: (mid + (textW / 2)) @ (by + 8)) ].
	chips do: [ :each |
		aCanvas strokeWidth: 1.5 color: TSTheme frameColor fillColor: TSTheme chipColor do: [
			aCanvas roundRectangleMinX: each value left maxX: each value right minY: each value top maxY: each value bottom rx: 5 ry: 5 ].
		self drawCentered: each key on: aCanvas font: font color: TSTheme ink in: each value ]! !

!TSCardMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
chips
	"Constructor name -> chip rectangle, in definition order."
	^ chips! !

!TSCardMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
orBars
	^ orBars! !

!TSClashMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:39:35 pm (UTC)'!
layoutShape
	"The shape OCaml found, a spark, and the shape it needed: they do not fit. Each shape sits centred in a slot as wide as its caption."
	| pad font labelH found spark wanted h x |
	self removeAllMorphs.
	pad := 8.
	font := TSTheme smallFont.
	labelH := font lineSpacing ceiling + 4.
	found := self shapeFor: type got.
	spark := TSSparkMorph type: nil context: context.
	wanted := self shapeFor: type expected.
	h := (found morphExtent y max: wanted morphExtent y) max: spark morphExtent y.
	slots := OrderedCollection new.
	x := pad.
	{ 'found' -> found. nil -> spark. 'expected' -> wanted } do: [ :each | | w |
		w := each key
			ifNil: [ each value morphExtent x + 20 ]
			ifNotNil: [ :caption | each value morphExtent x max: (font widthOfString: caption) ceiling + 4 ].
		self place: each value at: (x + ((w - each value morphExtent x) / 2)) rounded @ (pad + ((h - each value morphExtent y) / 2)) rounded.
		each key
			ifNil: [ sparkX := x + (w / 2) ]
			ifNotNil: [ slots add: each key -> (x @ (pad + h + 2) extent: w @ labelH) ].
		x := x + w + 6 ].
	self morphExtent: (x - 6 + pad) ceiling @ (pad + h + labelH + pad) ceiling! !

!TSClashMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:39:35 pm (UTC)'!
drawOn: aCanvas
	| font spark h |
	font := TSTheme smallFont.
	h := self morphExtent y.
	self drawPanel: (1 @ 1 corner: self morphExtent - 1) on: aCanvas fill: (TSTheme hex: '3A1C2A') radius: 6.
	slots do: [ :each |
		self drawCentered: each key on: aCanvas font: font color: TSTheme ink in: each value ].
	spark := TSTheme sparkColor.
	#(-1 1) do: [ :side |
		aCanvas line: (sparkX + (side * 20)) @ 14 to: (sparkX + (side * 25)) @ 9 width: 2 color: spark.
		aCanvas line: (sparkX + (side * 20)) @ (h - 30) to: (sparkX + (side * 25)) @ (h - 25) width: 2 color: spark ]! !

!TSContainerMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
kind
	"list, array, option and ref have their own drawing; any other constructor is a labelled crate with windows."
	^ (#('list' 'array' 'option' 'ref') includes: type baseName)
		ifTrue: [ type baseName ]
		ifFalse: [ 'other' ]! !

!TSContainerMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
tagText
	^ type baseName! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutArrayAt: origin
	"A row of equal cells."
	| x m |
	x := origin x.
	3 timesRepeat: [
		m := self place: (self shapeFor: type args first) at: x @ origin y.
		x := x + m morphExtent x + 8.
		cells add: x - 4 ].
	cells removeLast.
	^ (x - 8 - origin x) @ m morphExtent y! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:43:44 pm (UTC)'!
layoutListAt: origin
	"A deck: three offset sheets, any number of these. Sheets are opaque so see-through ghosts do not blur together."
	| m |
	#(14 7 0) do: [ :offset |
		m := self place: (TSDeckSheetMorph type: type args first context: context) at: origin + offset ].
	^ m morphExtent + 14! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutOptionAt: origin
	"The shape on one side of a dashed line, nothing on the other: maybe."
	| m emptyW |
	m := self place: (self shapeFor: type args first) at: origin.
	emptyW := (m morphExtent x min: 40) max: 34.
	cells add: origin x + m morphExtent x + 5.
	^ (m morphExtent x + 10 + emptyW) @ m morphExtent y! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutOtherAt: origin
	"One window per type parameter."
	| x maxH m |
	type args isEmpty ifTrue: [ ^ 0 @ 0 ].
	x := origin x.
	maxH := 0.
	type args do: [ :each |
		m := self place: (self shapeFor: each) at: (x + 4) @ (origin y + 4).
		cells add: (x @ origin y extent: m morphExtent + 8).
		maxH := maxH max: m morphExtent y + 8.
		x := x + m morphExtent x + 12 ].
	^ (x - 4 - origin x) @ maxH! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutRefAt: origin
	"A box with a lid: a cell you can open and change."
	^ (self place: (self shapeFor: type args first) at: origin) morphExtent! !

!TSContainerMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutShape
	| pad font tagH kind top ext w h |
	self removeAllMorphs.
	pad := 6.
	font := TSTheme smallFont.
	tagH := font lineSpacing ceiling + 2.
	kind := self kind.
	cells := OrderedCollection new.
	top := kind = 'ref' ifTrue: [ pad + 10 ] ifFalse: [ pad ].
	ext := (type args isEmpty and: [ kind ~= 'other' ])
		ifTrue: [ 0 @ 0 ]
		ifFalse: [ self perform: ('layout', kind capitalized, 'At:') asSymbol with: pad @ top ].
	content := (pad @ top) extent: ext.
	w := (ext x + (2 * pad)) max: (font widthOfString: self tagText) ceiling + (2 * pad).
	h := top + ext y + 4 + tagH.
	self morphExtent: w ceiling @ h ceiling! !

!TSContainerMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
drawOn: aCanvas
	| r kind font tagH |
	r := 1 @ 1 corner: self morphExtent - 1.
	kind := self kind.
	self drawPanel: r on: aCanvas fill: TSTheme containerColor radius: 6.
	kind = 'array' ifTrue: [
		cells do: [ :cx |
			aCanvas line: cx @ content top to: cx @ content bottom width: 1.5 color: TSTheme frameColor ] ].
	kind = 'option' ifTrue: [
		cells do: [ :cx |
			self drawDashedFrom: cx @ content top to: cx @ content bottom on: aCanvas color: TSTheme frameColor width: 1.5 ].
		self
			drawCentered: 'none'
			on: aCanvas
			font: TSTheme smallFont
			color: (TSTheme frameColor alpha: 0.8)
			in: ((cells first + 4) @ content top corner: content right @ content bottom) ].
	kind = 'ref' ifTrue: [
		aCanvas
			strokeWidth: 1.5
			color: TSTheme frameColor
			fillColor: TSTheme trayColor
			do: [ aCanvas roundRectangleMinX: r left + 2 maxX: r right - 2 minY: r top + 2 maxY: r top + 11 rx: 3 ry: 3 ].
		aCanvas strokeWidth: 1.5 color: TSTheme frameColor fillColor: TSTheme ink do: [
			aCanvas circleCenter: (r left + 9) @ (r top + 6.5) radius: 3 ] ].
	kind = 'other' ifTrue: [
		cells do: [ :cell | self drawPanel: cell on: aCanvas fill: (TSTheme hex: '1C1F3F') radius: 4 ] ].
	font := TSTheme smallFont.
	tagH := font lineSpacing ceiling + 2.
	self
		drawCentered: self tagText
		on: aCanvas
		font: font
		color: TSTheme ink
		in: (0 @ (self morphExtent y - tagH - 2) extent: self morphExtent x @ tagH)! !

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

!TSDeckSheetMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:43:44 pm (UTC)'!
layoutShape
	"One opaque sheet of a list's deck, holding one copy of the element shape."
	| s |
	self removeAllMorphs.
	s := self place: (self shapeFor: type) at: 4 @ 4.
	self morphExtent: s morphExtent + 8! !

!TSDeckSheetMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:43:44 pm (UTC)'!
drawOn: aCanvas
	self drawPanel: (1 @ 1 corner: self morphExtent - 1) on: aCanvas fill: TSTheme trayColor radius: 5! !

!TSDrawersMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
layoutShape
	"One labelled drawer per record field. type holds the fields."
	| pad gap font labelW keyW shapeX y rows maxShapeW w |
	self removeAllMorphs.
	pad := 0.
	gap := 6.
	font := TSTheme codeFont.
	labelW := type inject: 20 into: [ :m :each | m max: (font widthOfString: each name) ceiling ].
	keyW := (type anySatisfy: [ :each | each isMutable ]) ifTrue: [ 20 ] ifFalse: [ 0 ].
	shapeX := pad + 10 + labelW + keyW + 12.
	y := pad.
	rows := OrderedCollection new.
	maxShapeW := 0.
	type do: [ :each | | s rowH |
		s := self shapeFor: each type.
		rowH := (s morphExtent y max: 22) + 10.
		self place: s at: shapeX @ (y + ((rowH - s morphExtent y) / 2)) rounded.
		maxShapeW := maxShapeW max: s morphExtent x.
		rows add: each -> (y @ rowH).
		y := y + rowH + gap ].
	w := shapeX + maxShapeW + 10 + pad.
	drawers := rows collect: [ :each |
		each key -> ((pad @ each value x) extent: (w - (2 * pad)) @ each value y) ].
	self morphExtent: w ceiling @ ((y - gap + pad) max: 10) ceiling! !

!TSDrawersMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
drawKeyAt: aPoint on: aCanvas
	"A small key: this drawer can be opened and its contents changed."
	| gold |
	gold := TSTheme atomColorFor: 'char'.
	aCanvas strokeWidth: 1.5 color: gold fillColor: Color transparent do: [
		aCanvas circleCenter: (aPoint x + 4) @ aPoint y radius: 3.5 ].
	aCanvas line: (aPoint x + 7.5) @ aPoint y to: (aPoint x + 15) @ aPoint y width: 1.5 color: gold.
	aCanvas line: (aPoint x + 12) @ aPoint y to: (aPoint x + 12) @ (aPoint y + 3.5) width: 1.5 color: gold.
	aCanvas line: (aPoint x + 15) @ aPoint y to: (aPoint x + 15) @ (aPoint y + 3.5) width: 1.5 color: gold! !

!TSDrawersMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
drawOn: aCanvas
	| font |
	font := TSTheme codeFont.
	drawers do: [ :each | | field r cy |
		field := each key.
		r := each value insetBy: 1.
		cy := r top + (r height / 2).
		field isMutable
			ifTrue: [
				aCanvas strokeWidth: 1.5 color: (TSTheme atomColorFor: 'char') fillColor: TSTheme trayColor do: [ self wavyRect: r on: aCanvas ].
				self drawKeyAt: (r left + 14 + (font widthOfString: field name)) @ cy on: aCanvas ]
			ifFalse: [ self drawPanel: r on: aCanvas fill: TSTheme trayColor radius: 4 ].
		self drawString: field name at: (r left + 8) @ (cy - (font lineSpacing / 2)) on: aCanvas font: font color: TSTheme ink ]! !

!TSDrawersMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:38:11 pm (UTC)'!
wavyRect: r on: aCanvas
	"A rectangle with wobbly edges: what is inside can change."
	| corners |
	corners := { r topLeft. r topRight. r bottomRight. r bottomLeft. r topLeft }.
	aCanvas moveTo: r topLeft.
	1 to: 4 do: [ :side | | from to length n direction normal |
		from := corners at: side.
		to := corners at: side + 1.
		length := from dist: to.
		n := (length / 10) rounded max: 1.
		direction := (to - from) / length.
		normal := (direction y negated @ direction x) * 2.5.
		1 to: n do: [ :i |
			aCanvas
				quadraticBezierTo: from + ((to - from) * (i / n))
				control: from + ((to - from) * ((i - 0.5) / n)) + (i odd ifTrue: [ normal ] ifFalse: [ normal negated ]) ] ].
	aCanvas closePath! !

!TSGhostMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
drawDetailsOn: aCanvas
	"Two eyes, and the ghost's letter on its body. In a hole they glow in the ghost's colour."
	| r eyeY ink |
	r := self shapeRect.
	ink := self isHole ifTrue: [ self ghostColor ] ifFalse: [ TSTheme darkInk ].
	eyeY := r top + (r width * 0.36).
	aCanvas strokeWidth: 0.5 color: ink fillColor: ink do: [
		aCanvas ellipseCenter: (r left + (r width * 0.33)) @ eyeY radius: 2.5 @ 3.5.
		aCanvas ellipseCenter: (r left + (r width * 0.67)) @ eyeY radius: 2.5 @ 3.5 ].
	self
		drawCentered: type name
		on: aCanvas
		font: TSTheme ghostFont
		color: ink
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

!TSGhostMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
canBeHole
	^ true! !

!TSGhostMorph methodsFor: 'holes' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
holeRimColor
	^ self ghostColor! !

!TSMachineMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:57:18 pm (UTC)'!
isNeverDelivering
	"Only the whole value's type can promise a ghost nobody feeds, as in 'a -> 'b. Inside ('a -> 'b) -> 'a list -> 'b list the caller decides what 'b is."
	^ context notNil and: [ (context isRoot: type) and: [ type hasPhantomResult ] ]! !

!TSMachineMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:58:28 pm (UTC)'!
layoutShape
	"Sockets stacked on the left, one plug on the right, a seam between sockets: feeding one gives back a smaller machine."
	| pad gap socketsW socketsH h y plugExt |
	self removeAllMorphs.
	pad := 8.
	gap := 10.
	sockets := type steps collect: [ :each | TSSocketMorph type: each arg context: context label: each label ].
	plug := self shapeFor: type result.
	(self isNeverDelivering and: [ plug canBeHole ]) ifTrue: [ plug beHole ].
	socketsW := sockets inject: 0 into: [ :m :each | m max: each morphExtent x ].
	socketsH := (sockets inject: 0 into: [ :m :each | m + each morphExtent y ]) + (gap * (sockets size - 1)).
	plugExt := plug morphExtent.
	h := (socketsH max: plugExt y) + (2 * pad).
	y := (h - socketsH) / 2.
	seams := OrderedCollection new.
	sockets withIndexDo: [ :each :i |
		self place: each at: pad @ y rounded.
		y := y + each morphExtent y.
		i < sockets size ifTrue: [
			seams add: y + (gap / 2).
			y := y + gap ] ].
	middle := pad + socketsW + 4.
	bodyRight := pad + socketsW + 26 + (plugExt x / 2).
	self place: plug at: (bodyRight - (plugExt x / 2)) rounded @ ((h - plugExt y) / 2) rounded.
	self morphExtent: (bodyRight + (plugExt x / 2) + 2) ceiling @ h ceiling! !

!TSMachineMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:58:28 pm (UTC)'!
plug
	^ plug! !

!TSMachineMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:58:28 pm (UTC)'!
sockets
	"In argument order, first socket first."
	^ sockets! !

!TSMachineMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
drawOn: aCanvas
	"A dark box with an arrow showing the flow from sockets to plug."
	| r cy |
	r := 1 @ 1 corner: bodyRight @ (self morphExtent y - 1).
	self drawPanel: r on: aCanvas fill: TSTheme machineColor radius: 8.
	seams do: [ :sy |
		self drawDashedFrom: 4 @ sy to: (bodyRight - 4) @ sy on: aCanvas color: TSTheme frameColor width: 1 ].
	cy := self morphExtent y / 2.
	aCanvas strokeWidth: 2.5 color: TSTheme frameColor fillColor: Color transparent do: [
		aCanvas
			moveTo: (middle + 4) @ (cy - 7);
			lineTo: (middle + 12) @ cy;
			lineTo: (middle + 4) @ (cy + 7) ]! !

!TSPuppetMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutShape
	"One button per method, each followed by the shape of what it answers."
	| pad rowGap topBar font buttonW y w |
	self removeAllMorphs.
	pad := 8.
	rowGap := 6.
	topBar := 16.
	font := TSTheme codeFont.
	buttonW := type methods inject: 40 into: [ :m :each | m max: (font widthOfString: '#', each key) ceiling + 18 ].
	buttons := OrderedCollection new.
	y := topBar + pad.
	w := 60.
	type methods do: [ :each | | s rowH |
		s := self shapeFor: each value.
		rowH := s morphExtent y max: 24.
		buttons add: ('#', each key) -> ((pad @ (y + ((rowH - 22) / 2)) rounded) extent: buttonW @ 22).
		self place: s at: (pad + buttonW + 10) @ (y + ((rowH - s morphExtent y) / 2)) rounded.
		w := w max: pad + buttonW + 10 + s morphExtent x.
		y := y + rowH + rowGap ].
	type methods isEmpty ifTrue: [ y := y + 16 ].
	panelRight := w + pad.
	self morphExtent: (panelRight + (type isOpen ifTrue: [ 28 ] ifFalse: [ 3 ])) ceiling @ (y - rowGap + pad) ceiling! !

!TSPuppetMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
drawOn: aCanvas
	"A marionette panel. Closed objects have a heavy sealed frame; open ones (..) a torn right edge: anything with at least these buttons fits."
	| top bottom right n step |
	top := 16.
	bottom := self morphExtent y - 2.
	right := panelRight.
	aCanvas line: (right * 0.2) @ 3 to: (right * 0.8) @ 3 width: 3 color: TSTheme frameColor.
	#(0.3 0.5 0.7) do: [ :f |
		aCanvas line: (right * f) @ 3 to: (right * f) @ top width: 1 color: TSTheme frameColor ].
	aCanvas
		strokeWidth: (type isOpen ifTrue: [ 1.5 ] ifFalse: [ 3 ])
		color: TSTheme frameColor
		fillColor: TSTheme puppetColor
		do: [
			aCanvas moveTo: 2 @ top; lineTo: right @ top.
			type isOpen
				ifTrue: [
					n := ((bottom - top) / 8) floor max: 2.
					step := (bottom - top) / n.
					1 to: n do: [ :i |
						aCanvas lineTo: (right + (i odd ifTrue: [ 7 ] ifFalse: [ 0 ])) @ (top + (i * step)) ] ]
				ifFalse: [ aCanvas lineTo: right @ bottom ].
			aCanvas lineTo: 2 @ bottom; closePath ].
	type isOpen ifTrue: [
		self
			drawString: '…'
			at: (right + 11) @ ((top + bottom) / 2 - 10)
			on: aCanvas
			font: TSTheme ghostFont
			color: TSTheme ink ].
	buttons do: [ :each |
		aCanvas
			strokeWidth: 1.5
			color: TSTheme frameColor
			fillColor: (TSTheme hex: '8E5FB0')
			do: [ aCanvas roundRectangleMinX: each value left maxX: each value right minY: each value top maxY: each value bottom rx: 11 ry: 11 ].
		self drawCentered: each key on: aCanvas font: TSTheme codeFont color: TSTheme ink in: each value ]! !

!TSPuppetMorph methodsFor: 'accessing' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
buttonLabels
	"The method names on the puppet's buttons, as drawn: #speak, #legs."
	^ buttons collect: [ :each | each key ]! !

!TSRecursionMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
naturalExtent
	^ ((TSTheme smallFont widthOfString: type baseName) + 36) ceiling @ 30! !

!TSRecursionMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
drawOn: aCanvas
	"A small dashed outline of the card being defined, with a curling arrow: this shape contains itself."
	| r cx cy rad k |
	r := 1 @ 1 corner: self morphExtent - 1.
	aCanvas fillRectangle: r color: TSTheme cardColor.
	self drawDashedRect: r on: aCanvas color: TSTheme frameColor width: 1.5.
	cx := 15. cy := self morphExtent y / 2. rad := 7. k := rad * 0.5523.
	aCanvas strokeWidth: 2 color: TSTheme ink fillColor: Color transparent do: [
		aCanvas moveTo: cx @ (cy - rad).
		aCanvas cubicBezierTo: (cx + rad) @ cy control1: (cx + k) @ (cy - rad) control2: (cx + rad) @ (cy - k).
		aCanvas cubicBezierTo: cx @ (cy + rad) control1: (cx + rad) @ (cy + k) control2: (cx + k) @ (cy + rad).
		aCanvas cubicBezierTo: (cx - rad) @ cy control1: (cx - k) @ (cy + rad) control2: (cx - rad) @ (cy + k) ].
	aCanvas line: (cx - rad) @ (cy - 2) to: (cx - rad - 4) @ (cy + 3) width: 2 color: TSTheme ink.
	aCanvas line: (cx - rad) @ (cy - 2) to: (cx - rad + 4) @ (cy + 3) width: 2 color: TSTheme ink.
	self drawString: type baseName at: 27 @ (cy - (TSTheme smallFont lineSpacing / 2)) on: aCanvas font: TSTheme smallFont color: TSTheme ink! !

!TSSocketMorph methodsFor: 'private' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
setLabel: aString
	label := aString ifNil: [ '' ]! !

!TSSocketMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
inner
	"The shape this socket accepts."
	^ inner! !

!TSSocketMorph methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
labelText
	"As OCaml writes it in a type: name: or ?name:"
	label isEmpty ifTrue: [ ^ '' ].
	^ label, ':'! !

!TSSocketMorph methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
isOptional
	^ label notEmpty and: [ label first = $? ]! !

!TSSocketMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
layoutShape
	"A plate with the accepted shape cut into it, and the argument label above."
	| pad font labelH w |
	self removeAllMorphs.
	pad := 5.
	font := TSTheme smallFont.
	inner := self shapeFor: type.
	inner canBeHole ifTrue: [ inner beHole ].
	labelH := self labelText isEmpty ifTrue: [ 0 ] ifFalse: [ font lineSpacing ceiling + 2 ].
	w := (inner morphExtent x + (2 * pad)) max: (font widthOfString: self labelText) ceiling + (2 * pad).
	self place: inner at: ((w - inner morphExtent x) / 2) rounded @ (pad + labelH).
	self morphExtent: w @ (inner morphExtent y + (2 * pad) + labelH)! !

!TSSocketMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
drawOn: aCanvas
	"Optional arguments get a dashed rim: you may leave this socket empty."
	| r plate |
	r := 1 @ 1 corner: self morphExtent - 1.
	plate := TSTheme hex: '1C1F3F'.
	self isOptional
		ifTrue: [
			aCanvas fillRectangle: r color: plate.
			self drawDashedRect: r on: aCanvas color: TSTheme frameColor width: 1.5 ]
		ifFalse: [ self drawPanel: r on: aCanvas fill: plate radius: 5 ].
	self labelText isEmpty ifFalse: [
		self drawString: self labelText at: 5 @ 3 on: aCanvas font: TSTheme smallFont color: TSTheme ink ]! !

!TSSocketMorph class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:41:36 pm (UTC)'!
type: aType context: aContext label: aString
	^ self new setLabel: aString; setType: aType context: aContext; yourself! !

!TSSparkMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
naturalExtent
	^ 36 @ 36! !

!TSSparkMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
drawDetailsOn: aCanvas
	self drawCentered: '!!' on: aCanvas font: TSTheme ghostFont color: TSTheme ink in: self shapeRect! !

!TSSparkMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
fillColor
	^ TSTheme sparkColor! !

!TSSparkMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
silhouetteOn: aCanvas in: r
	"A ten-pointed burst: two shapes collided here."
	| c outer inner points |
	c := r center.
	outer := (r width min: r height) / 2.
	inner := outer * 0.45.
	points := (0 to: 19) collect: [ :i | | angle radius |
		angle := (i * Float pi / 10) - (Float pi / 2).
		radius := i even ifTrue: [ outer ] ifFalse: [ inner ].
		c + ((angle cos * radius) @ (angle sin * radius)) ].
	aCanvas moveTo: points first.
	points allButFirst do: [ :each | aCanvas lineTo: each ].
	aCanvas closePath! !

!TSSparkMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
strokeColor
	^ TSTheme hex: 'FFD166'! !

!TSTrayMorph methodsFor: 'layout' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
layoutShape
	"Shapes side by side on one tray: this AND that."
	| pad sepW x h parts |
	self removeAllMorphs.
	pad := 6.
	sepW := 22.
	parts := type items collect: [ :each | self shapeFor: each ].
	h := (parts inject: 0 into: [ :m :each | m max: each morphExtent y ]) + (2 * pad) + 4.
	separators := OrderedCollection new.
	x := pad.
	parts withIndexDo: [ :each :i |
		self place: each at: x @ ((h - 4 - each morphExtent y) / 2) rounded.
		x := x + each morphExtent x.
		i < parts size ifTrue: [
			separators add: x + (sepW / 2).
			x := x + sepW ] ].
	self morphExtent: (x + pad) ceiling @ h ceiling! !

!TSTrayMorph methodsFor: 'drawing' stamp: ' 26/Nov/2026, 10:42:40 pm (UTC)'!
drawOn: aCanvas
	| r cy |
	r := 1 @ 1 corner: self morphExtent - 1.
	self drawPanel: r on: aCanvas fill: TSTheme trayColor radius: 6.
	aCanvas line: 5 @ (r bottom - 4) to: (r right - 5) @ (r bottom - 4) width: 2 color: TSTheme frameColor.
	cy := (self morphExtent y - 4) / 2.
	separators do: [ :sx |
		self
			drawCentered: '×'
			on: aCanvas
			font: TSTheme ghostFont
			color: TSTheme ink
			in: ((sx - 10) @ (cy - 10) corner: (sx + 10) @ (cy + 10)) ]! !

!TSBridgeTest methodsFor: 'running' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
setUp
	"A scratch folder whose name needs shell quoting."
	scratch := '/tmp/typeshapes test it''s ', (Random new nextInteger: 1000000000) printString.
	OSProcess waitForCommand: 'mkdir -p ', (TSBridge shellQuote: scratch)! !

!TSBridgeTest methodsFor: 'running' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
tearDown
	OSProcess waitForCommand: 'rm -rf ', (TSBridge shellQuote: scratch)! !

!TSBridgeTest methodsFor: 'helpers' stamp: ' 27/Nov/2026, 9:33:21 pm (UTC)'!
copyStdlibCommandTo: aFolder
	"Copy OCaml's stdlib .cmi files: from the bundle when running in one, else from the opam switch next to the repository."
	| root source |
	root := TSBridge repositoryRoot.
	source := (root, '/ocaml/stdlib') asDirectoryEntry exists
		ifTrue: [ TSBridge shellQuote: root, '/ocaml/stdlib' ]
		ifFalse: [ '"$(', (TSBridge shellQuote: root, '/_opam/bin/ocamlc'), ' -where)"' ].
	^ 'cp ', source, '/*.cmi ', (TSBridge shellQuote: aFolder)! !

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

!TSBridgeTest methodsFor: 'tests' stamp: ' 27/Nov/2026, 9:33:21 pm (UTC)'!
testBundledStdlibIsUsed
	"Lay out a bundle in the scratch folder: the helper plus ocaml/stdlib. With the .cmi files there, types arrive; with the folder empty, OCaml says it cannot find Stdlib, which proves the bridge pointed it there."
	| realRoot items |
	realRoot := TSBridge repositoryRoot.
	OSProcess waitForCommand: 'mkdir -p ', (TSBridge shellQuote: scratch, '/ocaml/_build'), ' ', (TSBridge shellQuote: scratch, '/ocaml/stdlib'),
		' && ln -s ', (TSBridge shellQuote: realRoot, '/ocaml/_build/oshapes'), ' ', (TSBridge shellQuote: scratch, '/ocaml/_build/oshapes'),
		' && ', (self copyStdlibCommandTo: scratch, '/ocaml/stdlib/').
	[
		TSBridge repositoryRoot: scratch.
		self assert: (TSBridge new environmentPrefix beginsWith: 'OCAMLLIB=').
		items := TSBridge new itemsFor: 'let n = List.length [1; 2];;'.
		self assert: items first isValue.
		self assert: items first printed equals: 'int'.
		OSProcess waitForCommand: 'rm -f ', (TSBridge shellQuote: scratch, '/ocaml/stdlib'), '/*.cmi'.
		items := TSBridge new itemsFor: 'let n = List.length [1; 2];;'.
		self assert: items first isError.
		self assert: (items first message includesSubString: 'Stdlib') ]
		ensure: [ TSBridge repositoryRoot: nil ]! !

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

!TSBridgeTest methodsFor: 'tests' stamp: ' 27/Nov/2026, 9:32:04 pm (UTC)'!
testNoBundledStdlibMeansNoPrefix
	[
		TSBridge repositoryRoot: scratch.
		self assert: TSBridge new environmentPrefix equals: '' ]
		ensure: [ TSBridge repositoryRoot: nil ]! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:25:55 pm (UTC)'!
testOutputThatIsNotJson
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'echo Segmentation fault; exit 139');
		itemsFor: 'let x = 1;;'.
	self assert: items first isError.
	self assert: (items first message includesSubString: 'did not answer JSON').
	self assert: (items first message includesSubString: 'Segmentation fault')! !

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:00:38 pm (UTC)'!
testRealHelperIgnoresWarnings
	"OCaml warns that ?sep cannot be erased here; the types must still arrive."
	| items |
	items := TSBridge new itemsFor: 'let join ?(sep = ", ") ~words = String.concat sep words;;'.
	self assert: items first isValue.
	self assert: items first printed equals: '?sep:string -> words:string list -> string'! !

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

!TSBridgeTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:00:38 pm (UTC)'!
testStderrDoesNotSpoilTheJson
	| items |
	items := TSBridge new
		helperPath: (self fakeHelper: 'echo Warning 16 >&2; echo ''{"version":1,"items":[{"kind":"error","message":"fine"}]}''');
		itemsFor: 'let x = 1;;'.
	self assert: items size equals: 1.
	self assert: items first message equals: 'fine'! !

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

!TSMethodSetPropertyTest methodsFor: 'configuration' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
caseCount
	^ 100! !

!TSMethodSetPropertyTest methodsFor: 'configuration' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
methodPool
	"Method names the generator draws from. Readable, so a shrunk failure reads like a story."
	^ #('speak' 'legs' 'fly' 'swim' 'quack' 'weight' 'battery' 'name' 'size' 'color')! !

!TSMethodSetPropertyTest methodsFor: 'generating' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
cases
	random := Random seed: self class seed.
	^ (1 to: self caseCount) collect: [ :i | self newCase ]! !

!TSMethodSetPropertyTest methodsFor: 'generating' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
newCase
	"{ S. R }: the object's methods and the methods the function calls. Half the time R is drawn from S, so both outcomes of 'fits iff R is a subset of S' are common."
	| s r |
	s := self randomSubsetOf: self methodPool.
	r := random next < 0.5
		ifTrue: [ self randomSubsetOf: s ]
		ifFalse: [ self randomSubsetOf: self methodPool ].
	^ { s. r }! !

!TSMethodSetPropertyTest methodsFor: 'generating' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
randomSubsetOf: aCollection
	"A non-empty subset, each element kept with probability 0.35, in the collection's order."
	| subset |
	[ subset := aCollection select: [ :each | random next < 0.35 ].
	  subset isEmpty ] whileTrue.
	^ subset asArray! !

!TSMethodSetPropertyTest methodsFor: 'OCaml' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
itemGroupsFor: someCases
	"One helper run for all cases; answer, per case, its three items: obj, need, ok."
	| items |
	items := TSBridge new itemsFor: (self sourceFor: someCases).
	self
		assert: items size = (someCases size * 3)
		description: 'Expected three items per case from the helper, got ', items size printString, ': ', (items first isError ifTrue: [ items first message ] ifFalse: [ '' ]).
	^ (1 to: someCases size) collect: [ :i | items copyFrom: i * 3 - 2 to: i * 3 ]! !

!TSMethodSetPropertyTest methodsFor: 'OCaml' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
sourceFor: someCases
	^ String streamContents: [ :s |
		someCases withIndexDo: [ :each :i | self write: each index: i on: s ] ]! !

!TSMethodSetPropertyTest methodsFor: 'OCaml' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
write: aCase index: i on: aStream
	"Three phrases per case: the object, the function that calls R, and the call."
	| s r |
	s := aCase first.
	r := aCase second.
	aStream nextPutAll: 'let obj_'; print: i; nextPutAll: ' = object'.
	s do: [ :m | aStream nextPutAll: ' method '; nextPutAll: m; nextPutAll: ' = 0' ].
	aStream nextPutAll: ' end;;'; newLine.
	aStream nextPutAll: 'let need_'; print: i; nextPutAll: ' o = '.
	r size = 1
		ifTrue: [ aStream nextPutAll: 'o#'; nextPutAll: r first ]
		ifFalse: [
			aStream nextPut: $(.
			r do: [ :m | aStream nextPutAll: 'o#'; nextPutAll: m ] separatedBy: [ aStream nextPutAll: ', ' ].
			aStream nextPut: $) ].
	aStream nextPutAll: ';;'; newLine.
	aStream nextPutAll: 'let ok_'; print: i; nextPutAll: ' = need_'; print: i; nextPutAll: ' obj_'; print: i; nextPutAll: ';;'; newLine! !

!TSMethodSetPropertyTest methodsFor: 'running' stamp: ' 28/Nov/2026, 12:23:00 am (UTC)'!
check: propertyName holds: aBlock
	"aBlock takes a case and its items and answers nil when the property holds, or why it does not. Fails with the seed and a smallest failing case."
	| cases groups |
	cases := self cases.
	groups := self itemGroupsFor: cases.
	cases with: groups do: [ :aCase :items | | reason |
		reason := aBlock value: aCase value: items.
		reason ifNotNil: [
			^ self assert: false description: (self report: propertyName case: aCase reason: reason holds: aBlock) ] ]! !

!TSMethodSetPropertyTest methodsFor: 'shrinking' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
failureOf: aCase holds: aBlock
	"Run one case on its own; answer why the property fails for it, or nil."
	^ aBlock value: aCase value: (self itemGroupsFor: { aCase }) first! !

!TSMethodSetPropertyTest methodsFor: 'shrinking' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
report: propertyName case: aCase reason: aString holds: aBlock
	| smallest |
	smallest := self shrink: aCase holds: aBlock.
	^ String streamContents: [ :s |
		s nextPutAll: 'Property failed: '; nextPutAll: propertyName; newLine.
		s nextPutAll: 'seed: '; print: self class seed; newLine.
		s nextPutAll: 'case: S = '; print: aCase first; nextPutAll: ', R = '; print: aCase second; newLine.
		s nextPutAll: 'why: '; nextPutAll: aString; newLine.
		s nextPutAll: 'smallest: S = '; print: smallest first; nextPutAll: ', R = '; print: smallest second; newLine.
		s nextPutAll: 'why: '; nextPutAll: (self failureOf: smallest holds: aBlock); newLine.
		s nextPutAll: 'OCaml:'; newLine; nextPutAll: (self sourceFor: { smallest }) ]! !

!TSMethodSetPropertyTest methodsFor: 'shrinking' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
shrink: aCase holds: aBlock
	"Remove one method at a time from S or R, keeping both non-empty, while the property still fails. Answer the smallest failing case found."
	| current improved |
	current := aCase.
	[ improved := false.
	  (self smallerThan: current) do: [ :candidate |
		(improved not and: [ (self failureOf: candidate holds: aBlock) notNil ]) ifTrue: [
			current := candidate.
			improved := true ] ].
	  improved ] whileTrue.
	^ current! !

!TSMethodSetPropertyTest methodsFor: 'shrinking' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
smallerThan: aCase
	| s r smaller |
	s := aCase first.
	r := aCase second.
	smaller := OrderedCollection new.
	s size > 1 ifTrue: [ s do: [ :m | smaller add: { s copyWithout: m. r } ] ].
	r size > 1 ifTrue: [ r do: [ :m | smaller add: { s. r copyWithout: m } ] ].
	^ smaller! !

!TSMethodSetPropertyTest methodsFor: 'helpers' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
drawsCleanly: aMorph
	| form canvas |
	form := Form extent: aMorph morphExtent + 4 depth: 32.
	canvas := VectorCanvas onForm: form.
	canvas fullDraw: aMorph.
	aMorph allMorphsDo: [ :each | each isKnownFailing ifTrue: [ ^ false ] ].
	^ true! !

!TSMethodSetPropertyTest methodsFor: 'helpers' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
methodNamesOf: anObjectType
	^ (anObjectType methods collect: [ :each | each key ]) asSet! !

!TSMethodSetPropertyTest methodsFor: 'properties' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
fitsIffSubsetFor: aCase items: items
	"12.2: the call type-checks if and only if R is a subset of S; otherwise the clash is the closed object S found where the open object R was expected."
	| ok fits |
	ok := items third.
	fits := aCase second allSatisfy: [ :m | aCase first includes: m ].
	fits ifTrue: [
		ok isValue ifTrue: [ ^ nil ].
		^ 'R is a subset of S but the call was rejected: ', ok message ].
	ok isValue ifTrue: [ ^ 'R is not a subset of S but the call type-checked: ', ok printed ].
	ok hasClash ifFalse: [ ^ 'rejected without a found/expected clash: ', ok message ].
	(ok got isObject and: [ ok got isOpen not ]) ifFalse: [ ^ 'the found type is not the closed object' ].
	(self methodNamesOf: ok got) = aCase first asSet ifFalse: [
		^ 'found methods ', (self methodNamesOf: ok got) asSortedCollection asArray printString, ' but S is ', aCase first printString ].
	(ok expected isObject and: [ ok expected isOpen ]) ifFalse: [ ^ 'the expected type is not an open object' ].
	(self methodNamesOf: ok expected) = aCase second asSet ifFalse: [
		^ 'expected methods ', (self methodNamesOf: ok expected) asSortedCollection asArray printString, ' but R is ', aCase second printString ].
	^ nil! !

!TSMethodSetPropertyTest methodsFor: 'properties' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
inferredRequirementsFor: aCase items: items
	"12.1: fun o -> (o#r1, ..., o#rn) is inferred as an open object type with exactly the methods R."
	| need t |
	need := items second.
	need isValue ifFalse: [ ^ 'the function did not type-check: ', need message ].
	t := need type.
	(t isArrow and: [ t arg isObject ]) ifFalse: [ ^ 'not a function of an object: ', need printed ].
	t arg isOpen ifFalse: [ ^ 'the inferred object type is closed: ', need printed ].
	(self methodNamesOf: t arg) = aCase second asSet ifFalse: [
		^ 'inferred methods ', (self methodNamesOf: t arg) asSortedCollection asArray printString, ' but R is ', aCase second printString ].
	^ nil! !

!TSMethodSetPropertyTest methodsFor: 'properties' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
puppetsFor: aCase items: items
	"12.3: the object is a sealed puppet with a button per method in S; the function's socket holds a torn puppet with a button per method in R; everything draws."
	| buttons objectMorph needMorph socketPuppet resultMorph |
	buttons := [ :names | (names collect: [ :m | '#', m ]) asSet ].
	objectMorph := TSShapeFactory diagramFor: items first type.
	(objectMorph isKindOf: TSPuppetMorph) ifFalse: [ ^ 'the object is not drawn as a puppet' ].
	objectMorph type isOpen ifTrue: [ ^ 'the object puppet is torn, it should be sealed' ].
	objectMorph buttonLabels asSet = (buttons value: aCase first) ifFalse: [
		^ 'object buttons ', objectMorph buttonLabels printString, ' but S is ', aCase first printString ].
	needMorph := TSShapeFactory diagramFor: items second type.
	socketPuppet := needMorph sockets first inner.
	(socketPuppet isKindOf: TSPuppetMorph) ifFalse: [ ^ 'the socket does not hold a puppet' ].
	socketPuppet type isOpen ifFalse: [ ^ 'the socket puppet is sealed, it should be torn' ].
	socketPuppet buttonLabels asSet = (buttons value: aCase second) ifFalse: [
		^ 'socket buttons ', socketPuppet buttonLabels printString, ' but R is ', aCase second printString ].
	resultMorph := TSShapeFactory diagramForItem: items third.
	{ objectMorph. needMorph. resultMorph } do: [ :each |
		(self drawsCleanly: each) ifFalse: [ ^ each class name, ' did not draw cleanly' ] ].
	^ nil! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testGeneratorCoversBothOutcomes
	"A property about 'iff' is only tested if both sides come up often."
	| cases fitting |
	cases := self cases.
	self assert: cases size equals: self caseCount.
	self assert: (cases allSatisfy: [ :each | each first notEmpty and: [ each second notEmpty ] ]).
	fitting := cases count: [ :each | each second allSatisfy: [ :m | each first includes: m ] ].
	self assert: fitting >= 20 description: 'too few cases where R is a subset of S'.
	self assert: cases size - fitting >= 20 description: 'too few cases where R is not a subset of S'! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testInferredTypeHasExactlyTheMethodsCalled
	self
		check: 'the inferred type of fun o -> (o#r1, ...) is an open object with exactly R'
		holds: [ :aCase :items | self inferredRequirementsFor: aCase items: items ]! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testObjectFitsIfAndOnlyIfItHasTheMethods
	self
		check: 'an object with methods S fits a function calling R iff R is a subset of S'
		holds: [ :aCase :items | self fitsIffSubsetFor: aCase items: items ]! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testPuppetsShowTheMethodSets
	self
		check: 'objects are sealed puppets with S, sockets hold torn puppets with R'
		holds: [ :aCase :items | self puppetsFor: aCase items: items ]! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testSameSeedSameCases
	self assert: self cases equals: self cases! !

!TSMethodSetPropertyTest methodsFor: 'tests' stamp: ' 28/Nov/2026, 12:20:43 am (UTC)'!
testShrinkingFindsTheSmallestFailingCase
	"A deliberately false property: no function ever calls #fly. Shrinking must strip everything but one method of S and #fly in R."
	| falseProperty smallest report |
	falseProperty := [ :aCase :items | (aCase second includes: 'fly') ifTrue: [ 'R calls fly' ] ifFalse: [ nil ] ].
	smallest := self shrink: { #('speak' 'legs' 'fly'). #('swim' 'fly' 'size') } holds: falseProperty.
	self assert: smallest first size equals: 1.
	self assert: smallest second equals: #('fly').
	report := self report: 'no function calls fly' case: { #('speak' 'fly'). #('fly' 'swim') } reason: 'R calls fly' holds: falseProperty.
	self assert: (report includesSubString: 'seed: ', self class seed printString).
	self assert: (report includesSubString: 'smallest:').
	self assert: (report includesSubString: 'let need_1 o = o#fly;;')! !

!TSMethodSetPropertyTest class methodsFor: 'configuration' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
seed
	"The seed every property starts from. Change it with seed: to explore, or to reproduce a reported failure."
	^ Seed ifNil: [ 20261127 ]! !

!TSMethodSetPropertyTest class methodsFor: 'configuration' stamp: ' 28/Nov/2026, 12:20:04 am (UTC)'!
seed: anIntegerOrNil
	Seed := anIntegerOrNil! !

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

!TSModelTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testErrorItemWithClash
	| e |
	e := self item: '{"kind":"error","message":"Error: ...","got":{"k":"con","name":"string","args":[]},"expected":{"k":"con","name":"int","args":[]}}'.
	self assert: e hasClash.
	self assert: e got baseName equals: 'string'.
	self assert: e expected baseName equals: 'int'.
	self deny: (self item: '{"kind":"error","message":"Syntax error"}') hasClash! !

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

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
assertTreeDrawsCleanly: aMorph
	| form canvas failing |
	form := Form extent: aMorph morphExtent + 4 depth: 32.
	canvas := VectorCanvas onForm: form.
	canvas fullDraw: aMorph.
	failing := OrderedCollection new.
	aMorph allMorphsDo: [ :each | each isKnownFailing ifTrue: [ failing add: each ] ].
	self assert: failing isEmpty! !

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
from: argType to: resType
	^ TSArrow label: '' arg: argType res: resType! !

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
int
	^ TSConstructor name: 'int' args: #()! !

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
itemsFor: aString
	^ TSBridge new itemsFor: aString! !

!TSMorphTest methodsFor: 'helpers' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
var: aName
	^ TSVar name: aName! !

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

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testClashShowsFoundSparkExpected
	| e m |
	e := (self itemsFor: 'let bad = 1 + "2";;') first.
	self assert: e hasClash.
	m := TSShapeFactory diagramForItem: e.
	self assert: (m isKindOf: TSClashMorph).
	self assert: (m submorphs count: [ :each | each isKindOf: TSSparkMorph ]) equals: 1.
	self assert: (m submorphs count: [ :each | each isKindOf: TSAtomMorph ]) equals: 2.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testContainerKinds
	#('list' 'array' 'option' 'ref' 'Hashtbl.t') do: [ :each | | m |
		m := TSShapeFactory diagramFor: (TSConstructor name: each args: { self int }).
		self assert: (m isKindOf: TSContainerMorph).
		self assertTreeDrawsCleanly: m ].
	self assert: (TSShapeFactory diagramFor: (TSConstructor name: 'list' args: { self int })) submorphs size equals: 3.
	self assert: (TSShapeFactory diagramFor: (TSConstructor name: 'Stdlib.ref' args: { self int })) kind equals: 'ref'.
	self assert: (TSShapeFactory diagramFor: (TSConstructor name: 'Hashtbl.t' args: { self int. self var: 'a' })) submorphs size equals: 2! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testErrorWithoutClashIsASpark
	| m |
	m := TSShapeFactory diagramForItem: (self itemsFor: 'let x = ;;') first.
	self assert: (m isKindOf: TSSparkMorph).
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testEveryTourItemDraws
	"Values, type cards and errors in ocaml/examples/tour.ml."
	| items |
	items := self itemsFor: (TSBridge repositoryRoot, '/ocaml/examples/tour.ml') asFileEntry fileContents.
	self assert: (items count: [ :each | each isType ]) equals: 3.
	self assert: (items count: [ :each | each isError ]) equals: 2.
	items do: [ :each | self assertTreeDrawsCleanly: (TSShapeFactory diagramForItem: each) ]! !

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

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testHigherOrderArgumentIsANestedMachine
	| m |
	m := TSShapeFactory diagramFor: (self from: (self from: self int to: self int) to: self int).
	self assert: (m sockets first inner isKindOf: TSMachineMorph).
	self deny: m sockets first inner isHole! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testHollowPlugOnlyForTheWholeValue
	| forever map inner |
	forever := TSShapeFactory diagramFor: (self from: (self var: 'a') to: (self var: 'b')).
	self assert: forever plug isHole.
	map := TSShapeFactory diagramFor: (self
		from: (self from: (self var: 'a') to: (self var: 'b'))
		to: (self
			from: (TSConstructor name: 'list' args: { self var: 'a' })
			to: (TSConstructor name: 'list' args: { self var: 'b' }))).
	inner := map sockets first inner.
	self assert: (inner isKindOf: TSMachineMorph).
	self deny: inner plug isHole! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testLabelledAndOptionalSockets
	| t m |
	t := TSArrow label: '?sep' arg: (TSConstructor name: 'option' args: { self int })
		res: (TSArrow label: 'name' arg: self int res: self int).
	m := TSShapeFactory diagramFor: t.
	self assert: m sockets first isOptional.
	self assert: m sockets first labelText equals: '?sep:'.
	self deny: m sockets last isOptional.
	self assert: m sockets last labelText equals: 'name:'.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testMachineHasOneSocketPerArgumentAndSolidPlug
	"int -> int -> int"
	| m |
	m := TSShapeFactory diagramFor: (self from: self int to: (self from: self int to: self int)).
	self assert: (m isKindOf: TSMachineMorph).
	self assert: m sockets size equals: 2.
	self assert: (m sockets allSatisfy: [ :each | each inner isHole ]).
	self deny: m plug isHole.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testNamedTypeWithoutParametersIsATag
	| m |
	m := TSShapeFactory diagramFor: (TSConstructor name: 'person' args: #()).
	self assert: (m isKindOf: TSContainerMorph).
	self assert: m tagText equals: 'person'.
	self assert: m submorphs isEmpty.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testOpenAndClosedPuppets
	| closed open |
	closed := TSShapeFactory diagramFor: (TSObject methods: { 'speak' -> self int. 'legs' -> self int } isOpen: false).
	open := TSShapeFactory diagramFor: (TSObject methods: { 'speak' -> (self var: 'a') } isOpen: true).
	self assert: (closed isKindOf: TSPuppetMorph).
	self assert: closed submorphs size equals: 2.
	self assertTreeDrawsCleanly: closed.
	self assertTreeDrawsCleanly: open.
	self assertTreeDrawsCleanly: (TSShapeFactory diagramFor: (TSObject methods: #() isOpen: false))! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testOtherTypesNamedLikeAFieldAreNotRecursive
	"Only the type being defined is recursive; a list inside it is still a deck."
	| m |
	m := TSShapeFactory diagramForItem: (self itemsFor: 'type bag = { items : int list };;') first.
	m allMorphsDo: [ :each | self deny: (each isKindOf: TSRecursionMorph) ]! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testRecordCardHasDrawers
	| m drawers |
	m := TSShapeFactory diagramForItem: (self itemsFor: 'type person = { name : string; mutable age : int };;') first.
	drawers := m submorphs detect: [ :each | each isKindOf: TSDrawersMorph ].
	self assert: drawers submorphs size equals: 2.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testRecursiveReferencesBecomeMarkers
	| m markers |
	m := TSShapeFactory diagramForItem: (self itemsFor: 'type ''a tree = Leaf | Node of ''a tree * ''a * ''a tree;;') first.
	markers := OrderedCollection new.
	m allMorphsDo: [ :each | (each isKindOf: TSRecursionMorph) ifTrue: [ markers add: each ] ].
	self assert: markers size equals: 2.
	self assertTreeDrawsCleanly: m! !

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

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testTrayHoldsEachItem
	| m |
	m := TSShapeFactory diagramFor: (TSTuple items: { self int. self var: 'a'. self int }).
	self assert: (m isKindOf: TSTrayMorph).
	self assert: m submorphs size equals: 3.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:30:51 pm (UTC)'!
testUnsupportedBecomesCrateWithPrintedType
	| m |
	m := TSShapeFactory diagramFor: (TSUnsupported printed: '[> `Red ]').
	self assert: (m isKindOf: TSCrateMorph).
	self assert: m label equals: '[> `Red ]'.
	self assertDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:39:53 pm (UTC)'!
testVariantCardHasChipsAndOrBars
	| m |
	m := TSShapeFactory diagramForItem: (self itemsFor: 'type suit = Hearts | Diamonds | Clubs | Spades;;') first.
	self assert: (m isKindOf: TSCardMorph).
	self assert: (m chips collect: [ :each | each key ]) asArray equals: #('Hearts' 'Diamonds' 'Clubs' 'Spades').
	self assert: m orBars size equals: 3.
	self assertTreeDrawsCleanly: m! !

!TSMorphTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 10:57:41 pm (UTC)'!
testWholeTourDraws
	"Every value in ocaml/examples/tour.ml, through the real helper."
	| items |
	items := TSBridge new itemsFor: (TSBridge repositoryRoot, '/ocaml/examples/tour.ml') asFileEntry fileContents.
	self assert: (items count: [ :each | each isValue ]) > 15.
	items do: [ :each |
		each isValue ifTrue: [ self assertTreeDrawsCleanly: (TSShapeFactory diagramFor: each type) ] ]! !

!TSWorkbenchTest methodsFor: 'running' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
tearDown
	window ifNotNil: [ window delete ]! !

!TSWorkbenchTest methodsFor: 'helpers' stamp: ' 27/Nov/2026, 8:39:06 pm (UTC)'!
openWith: ocamlSource
	"Build the window without opening it: openInWorld adds windows later, after tearDown could delete them."
	| model |
	model := TSWorkbench new.
	model contents: ocamlSource.
	window := TSWorkbenchWindow new.
	window model: model; buildMorphicWindow.
	^ model! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testBackgroundCheckReturnsAtOnce
	"check must not wait for OCaml: the UI keeps running while the helper works."
	| model |
	model := TSWorkbench new.
	model contents: 'let a = 1;;'.
	model check.
	self assert: model isChecking.
	self assert: model status equals: 'Asking OCaml...'! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testBrokenDiagramBecomesACrate
	"A type the factory cannot handle must not stop the row, or the others."
	| row broken |
	broken := TSValueItem new setName: 'weird' printed: 'weird' type: Object new.
	row := TSResultRowMorph item: broken.
	self assert: (row submorphs anySatisfy: [ :each | (each isKindOf: TSCrateMorph) and: [ each label beginsWith: 'could not draw' ] ])! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testCheckShowsOneRowPerItemInOrder
	| model |
	model := self openWith: 'let a = 1;;
type t = A | B;;
let bad = 1 + "2";;'.
	model checkNow.
	self assert: (window resultRows collect: [ :each | each item class ]) asArray equals: { TSValueItem. TSTypeItem. TSErrorItem }.
	self assert: model status equals: '1 value, 1 type, 1 error'! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testEmptyResultsShowAHint
	self openWith: 'let a = 1;;'.
	self assert: window resultRows isEmpty! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testExamplesLoadAndDraw
	| model |
	model := self openWith: ''.
	self assert: (model exampleFiles collect: [ :each | each name ]) asArray equals: #('bugs-caught.ml' 'duck-typing.ml' 'tour.ml').
	model exampleFiles do: [ :each |
		model contents: each fileContents.
		model checkNow.
		self assert: window resultRows size equals: model items size.
		self assert: (model items anySatisfy: [ :i | i isError ]) ]! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 27/Nov/2026, 8:39:06 pm (UTC)'!
testLegendButtonOpensTheLegend
	| button legendWindow found |
	self openWith: 'let a = 1;;'.
	button := nil.
	window allMorphsDo: [ :each | ((each isKindOf: PluggableButtonMorph) and: [ each label = 'Legend' ]) ifTrue: [ button := each ] ].
	self assert: button notNil.
	self assert: (button instVarNamed: 'actionSelector') equals: #openLegend.
	legendWindow := TSLegendMorph window.
	self assert: legendWindow label equals: 'TypeShapes legend'.
	found := false.
	legendWindow allMorphsDo: [ :each | (each isKindOf: TSLegendMorph) ifTrue: [ found := true ] ].
	self assert: found! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 27/Nov/2026, 8:37:52 pm (UTC)'!
testLegendCoversEveryTerm
	"Every term of docs/design-language.md appears in the legend."
	| text |
	text := String streamContents: [ :s |
		TSLegendMorph sections do: [ :section |
			s nextPutAll: section key asLowercase; space.
			section value do: [ :entry | s nextPutAll: (entry at: 1); space ] ] ].
	#('atom' 'machine' 'socket' 'plug' 'tray' 'list' 'array' 'option' 'ref' 'container' 'card' 'drawer' 'ghost' 'puppet' 'crate' 'spark' 'recursion')
		do: [ :term | self assert: (text includesSubString: term) description: term , ' is missing from the legend' ]! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 27/Nov/2026, 8:37:52 pm (UTC)'!
testLegendDrawsCleanly
	| legend form canvas failing |
	legend := TSLegendMorph built.
	form := Form extent: legend morphExtent depth: 32.
	canvas := VectorCanvas onForm: form.
	canvas fullDraw: legend.
	failing := OrderedCollection new.
	legend allMorphsDo: [ :each | each isKnownFailing ifTrue: [ failing add: each ] ].
	self assert: failing isEmpty! !

!TSWorkbenchTest methodsFor: 'tests' stamp: ' 26/Nov/2026, 11:47:44 pm (UTC)'!
testSummaryWording
	| model |
	model := TSWorkbench new.
	model contents: 'let a = 1;;
let b = 2;;'.
	model checkNow.
	self assert: model summary equals: '2 values'.
	model contents: '(* nothing *)'.
	model checkNow.
	self assert: model summary equals: 'Nothing to show.'! !

!TSBridge methodsFor: 'initialization' stamp: ' 26/Nov/2026, 10:25:25 pm (UTC)'!
initialize
	super initialize.
	timeoutSeconds := 10! !

!TSBridge methodsFor: 'accessing' stamp: ' 27/Nov/2026, 9:31:43 pm (UTC)'!
bundledStdlib
	"The release bundle ships OCaml's standard library .cmi files here."
	^ self class repositoryRoot, '/ocaml/stdlib'! !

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

!TSBridge methodsFor: 'checking' stamp: ' 27/Nov/2026, 9:31:43 pm (UTC)'!
itemsFor: ocamlSource
	"Type-check ocamlSource with the helper and answer its items. Failures answer a single error item instead of raising."
	| base inFile outFile errFile command process text errText |
	self helperPath asFileEntry exists ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper was not found at ', self helperPath,
			'. Build it with: make -C ', (self class shellQuote: self class repositoryRoot, '/ocaml')) ].
	base := '/tmp/typeshapes-', Time millisecondClockValue printString, '-', (Random new nextInteger: 1000000000) printString.
	inFile := base, '.ml'.
	outFile := base, '.json'.
	errFile := base, '.err'.
	[
		inFile asFileEntry fileContents: ocamlSource.
		command := self environmentPrefix, 'timeout ', timeoutSeconds printString, ' ',
			(self class shellQuote: self helperPath),
			' < ', (self class shellQuote: inFile),
			' > ', (self class shellQuote: outFile),
			' 2> ', (self class shellQuote: errFile).
		process := OSProcess waitForCommand: command.
		text := self contentsOf: outFile.
		errText := self contentsOf: errFile ]
		ensure: [
			{ inFile. outFile. errFile } do: [ :each |
				each asFileEntry exists ifTrue: [ each asFileEntry delete ] ] ].
	process exitCode = 124 ifTrue: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper took longer than ', timeoutSeconds printString, ' seconds and was stopped.') ].
	^ self itemsFromJsonText: text errorText: errText exitCode: process exitCode! !

!TSBridge methodsFor: 'checking' stamp: ' 26/Nov/2026, 11:00:38 pm (UTC)'!
itemsFromJsonText: aString errorText: errString exitCode: anInteger
	"Answer the items in the helper's JSON output, or a single error item explaining what went wrong. stderr only matters when stdout is not usable."
	| doc |
	doc := [ Json readFrom: aString readStream ]
		on: Error
		do: [ :e | nil ].
	(doc isKindOf: Dictionary) ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper did not answer JSON (exit code ', anInteger printString, '): ', aString, errString) ].
	(doc at: 'version' ifAbsent: [ nil ]) = self class helperVersion ifFalse: [
		^ Array with: (TSErrorItem message:
			'The OCaml helper speaks JSON version ', (doc at: 'version' ifAbsent: [ nil ]) printString,
			' but this image expects ', self class helperVersion printString, '. Rebuild it with make -C ocaml.') ].
	^ (doc at: 'items' ifAbsent: [ #() ]) collect: [ :each | TSItem fromJson: each ]! !

!TSBridge methodsFor: 'private' stamp: ' 26/Nov/2026, 11:00:38 pm (UTC)'!
contentsOf: aPath
	^ aPath asFileEntry exists
		ifTrue: [ aPath asFileEntry fileContents ]
		ifFalse: [ '' ]! !

!TSBridge methodsFor: 'shell' stamp: ' 27/Nov/2026, 9:31:43 pm (UTC)'!
environmentPrefix
	"Point the helper at the bundled standard library when there is one; otherwise it uses the one it was built with."
	^ self bundledStdlib asDirectoryEntry exists
		ifTrue: [ 'OCAMLLIB=', (self class shellQuote: self bundledStdlib), ' ' ]
		ifFalse: [ '' ]! !

!TSBridge class methodsFor: 'configuration' stamp: ' 27/Nov/2026, 9:31:43 pm (UTC)'!
guessRepositoryRoot
	"The first folder that holds ocaml/_build/oshapes: the repository the package was loaded from (<root>/cuis/TypeShapes.pck.st), or the folder of the image or its parent, which is how the release bundle is laid out."
	| candidates |
	candidates := OrderedCollection new.
	(CodePackage named: 'TypeShapes' createIfAbsent: false registerIfNew: false) ifNotNil: [ :package |
		package fullFileName ifNotNil: [ :file | candidates add: file asFileEntry parent parent pathName ] ].
	candidates add: Smalltalk imageName asFileEntry parent pathName.
	candidates add: Smalltalk imageName asFileEntry parent parent pathName.
	^ candidates
		detect: [ :each | (each, '/ocaml/_build/oshapes') asFileEntry exists ]
		ifNone: [ candidates first ]! !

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

!TSItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
fromJson: aDictionary
	"Answer the item for one entry of the helper's items list."
	| kind |
	(aDictionary isKindOf: Dictionary) ifFalse: [
		^ TSErrorItem message: 'Unexpected item from the helper: ', aDictionary printString ].
	kind := aDictionary at: 'kind' ifAbsent: [ nil ].
	kind = 'val' ifTrue: [ ^ TSValueItem fromJson: aDictionary ].
	kind = 'type' ifTrue: [ ^ TSTypeItem fromJson: aDictionary ].
	kind = 'error' ifTrue: [ ^ TSErrorItem fromJson: aDictionary ].
	^ TSErrorItem message: 'Unknown item kind from the helper: ', kind printString! !

!TSErrorItem methodsFor: 'private' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
setMessage: aString
	message := aString! !

!TSErrorItem methodsFor: 'private' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
setMessage: aString got: gotType expected: expectedType
	message := aString.
	got := gotType.
	expected := expectedType! !

!TSErrorItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
expected
	"The type OCaml needed there, for a type clash; otherwise nil."
	^ expected! !

!TSErrorItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
got
	"The type OCaml found, for a type clash; otherwise nil."
	^ got! !

!TSErrorItem methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
message
	"Answer OCaml's error message, unchanged."
	^ message! !

!TSErrorItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
hasClash
	^ got notNil and: [ expected notNil ]! !

!TSErrorItem methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:22:42 pm (UTC)'!
isError
	^ true! !

!TSErrorItem class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
fromJson: aDictionary
	^ self new
		setMessage: (aDictionary at: 'message' ifAbsent: [ 'Unknown error' ])
		got: ((aDictionary at: 'got' ifAbsent: [ nil ]) ifNotNil: [ :t | TSType fromJson: t ])
		expected: ((aDictionary at: 'expected' ifAbsent: [ nil ]) ifNotNil: [ :t | TSType fromJson: t ])! !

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

!TSShapeContext methodsFor: 'accessing' stamp: ' 26/Nov/2026, 10:57:18 pm (UTC)'!
rootType: aType
	rootType := aType! !

!TSShapeContext methodsFor: 'testing' stamp: ' 26/Nov/2026, 10:57:18 pm (UTC)'!
isRoot: aType
	"Answer whether aType is the whole diagram, not a part of it."
	^ rootType == aType! !

!TSShapeContext class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
forClash: anErrorItem
	"The found and expected types share ghost names, so they share ghost colours."
	| names |
	names := OrderedCollection new.
	anErrorItem got addVariablesTo: names.
	anErrorItem expected addVariablesTo: names.
	^ self new registerGhosts: names; yourself! !

!TSShapeContext class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 10:57:18 pm (UTC)'!
forType: aType
	"Answer a context whose ghost colours follow aType's reading order."
	^ self new
		registerGhosts: aType variables;
		rootType: aType;
		yourself! !

!TSShapeContext class methodsFor: 'instance creation' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
forTypeItem: aTypeItem
	"Ghosts follow the definition's parameters; references to the type itself become recursion markers."
	^ self new
		registerGhosts: (aTypeItem params inject: OrderedCollection new into: [ :acc :each | each addVariablesTo: acc. acc ]);
		recursiveName: aTypeItem name;
		yourself! !

!TSShapeFactory class methodsFor: 'shapes' stamp: ' 26/Nov/2026, 10:28:51 pm (UTC)'!
diagramFor: aType
	"Answer the morph for a whole type, with ghost colours assigned in reading order."
	^ self morphFor: aType in: (TSShapeContext forType: aType)! !

!TSShapeFactory class methodsFor: 'shapes' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
diagramForItem: anItem
	"Answer the diagram for one result row: a value's shape, a type's card, or the clash for an error."
	anItem isValue ifTrue: [ ^ self diagramFor: anItem type ].
	anItem isType ifTrue: [ ^ TSCardMorph type: anItem context: (TSShapeContext forTypeItem: anItem) ].
	anItem hasClash ifTrue: [ ^ TSClashMorph type: anItem context: (TSShapeContext forClash: anItem) ].
	^ TSSparkMorph type: nil context: nil! !

!TSShapeFactory class methodsFor: 'shapes' stamp: ' 26/Nov/2026, 11:37:03 pm (UTC)'!
morphFor: aType in: aContext
	aType isVar ifTrue: [ ^ TSGhostMorph type: aType context: aContext ].
	aType isAtom ifTrue: [ ^ TSAtomMorph type: aType context: aContext ].
	aType isArrow ifTrue: [ ^ TSMachineMorph type: aType context: aContext ].
	aType isTuple ifTrue: [ ^ TSTrayMorph type: aType context: aContext ].
	aType isObject ifTrue: [ ^ TSPuppetMorph type: aType context: aContext ].
	(aType isConstructor and: [ aContext notNil and: [ aContext recursiveName = aType baseName ] ])
		ifTrue: [ ^ TSRecursionMorph type: aType context: aContext ].
	aType isConstructor ifTrue: [ ^ TSContainerMorph type: aType context: aContext ].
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

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
cardColor
	^ self hex: '2F2547'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 11:37:50 pm (UTC)'!
chipColor
	"Constructor name chips on variant cards."
	^ self hex: '9C6B30'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
containerColor
	^ self hex: '262A50'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
crateColor
	^ self hex: '6B4F2A'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
darkInk
	"Text and details drawn on top of light shapes."
	^ self hex: '1B1F3B'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
frameColor
	"Outlines of machines, trays, containers and puppets."
	^ self hex: '8A90C9'! !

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

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
holeColor
	"The dark inside of a socket hole."
	^ self hex: '0E1024'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
ink
	"Light text on the night background."
	^ self hex: 'EDEDED'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
machineColor
	^ self hex: '2E3360'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
puppetColor
	^ self hex: '4A2C5E'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:28:13 pm (UTC)'!
sparkColor
	^ self hex: 'FF3B30'! !

!TSTheme class methodsFor: 'colours' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
trayColor
	^ self hex: '3A3F6B'! !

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

!TSTheme class methodsFor: 'fonts' stamp: ' 26/Nov/2026, 10:41:02 pm (UTC)'!
smallFont
	"Tags and argument labels."
	^ (FontFamily familyName: 'JetBrains Mono NL' pointSize: 10)
		ifNil: [ FontFamily defaultFamilyAndPointSize ]! !
