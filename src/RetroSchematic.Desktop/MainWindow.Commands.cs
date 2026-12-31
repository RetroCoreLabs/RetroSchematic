//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The window's named commands (UI style guide section 13): one per action, called <c>ui.thing.verb</c>. The
    /// menu item, the button, the shortcut and the MCP server all run the same command.
    /// </summary>
    /// <remarks>
    /// The table was first made from MainWindow.axaml (every element that had a Click handler; a menu item and a
    /// button with the same action share one command), and is kept by hand from then on: a new menu item or
    /// button gets its entry here, with no Click in the XAML. Each entry names the control and the handler that
    /// control runs; the MCP server runs the first entry (the menu item when there is one).
    /// </remarks>
    public partial class MainWindow
    {
        private void AddCommands()
        {
            Add("ui.file.new-sheet.nord-10-card", "File > New sheet > NORD-10 card", On(UiFileNewSheetNord10Card, OnNewForBus));
            Add("ui.file.new-sheet.nd-100-card", "File > New sheet > ND-100 card", On(UiFileNewSheetNd100Card, OnNewForBus));
            Add("ui.file.new-sheet.nd-500-card", "File > New sheet > ND-500 card", On(UiFileNewSheetNd500Card, OnNewForBus));
            Add("ui.file.new-sheet.bus-not-known-yet", "File > New sheet > Bus not known yet", On(UiFileNewSheetBusNotKnownYet, OnNew), On(TbNew, OnNew));
            Add("ui.file.open-sheet", "File > Open sheet...", On(UiFileOpenSheet, OnOpen), On(TbOpen, OnOpen));
            Add("ui.file.card-library", "File > Card library...", On(CardLibraryItem, OnCardLibrary));
            Add("ui.file.open-the-demo-sheet", "File > Open the demo sheet", On(OpenDemoItem, OnOpenDemo));
            Add("ui.file.save-sheet", "File > Save sheet", On(SaveItem, OnSave), On(TbSave, OnSave));
            Add("ui.file.save-sheet-as", "File > Save sheet as...", On(SaveAsItem, OnSaveAs));
            Add("ui.file.convert-to-a-card-with", "File > Convert to a card with pages", On(ConvertPagesItem, OnConvertToPages));
            Add("ui.file.add-a-page", "File > Add a page...", On(AddPageItem, OnAddPage));
            Add("ui.file.put-the-picked-part-on", "File > Put the picked part on page...", On(PartToPageItem, OnPartToPage));
            Add("ui.file.bus-use-all-cards", "File > Bus use, all cards...", On(BusUseItem, OnBusUse));
            Add("ui.file.board-info", "File > Board info...", On(BoardInfoItem, OnBoardInfo));
            Add("ui.file.import-board-info-from-the", "File > Import board info from the ND PCB catalogue...", On(ImportCatalogueItem, OnImportCatalogue));
            Add("ui.file.save-as-svg", "File > Save as SVG...", On(SaveSvgItem, OnSaveSvg), On(TbExportSvg, OnSaveSvg));
            Add("ui.file.export-png", "File > Export PNG...", On(ExportPngItem, OnExportPng), On(TbExportPng, OnExportPng));
            Add("ui.file.export-to-kicad", "File > Export to KiCad...", On(ExportKiCadItem, OnExportKiCad));
            Add("ui.file.export-to-logisim", "File > Export to Logisim...", On(ExportLogisimItem, OnExportLogisim));
            Add("ui.file.export-to-verilog", "File > Export to Verilog...", On(ExportVerilogItem, OnExportVerilog));
            Add("ui.file.export-to-verilog-for-an", "File > Export to Verilog for an FPGA...", On(ExportVerilogSynthesisItem, OnExportVerilogSynthesis));
            Add("ui.file.open-rsc-rsx-files-with", "File > Open .rsc/.rsx files with RetroSchematic", On(AssociateItem, OnAssociate));
            Add("ui.file.stop-opening-rsc-rsx-files", "File > Stop opening .rsc/.rsx files with RetroSchematic", On(UnassociateItem, OnUnassociate));
            Add("ui.file.exit", "File > Exit", On(UiFileExit, OnExit));
            Add("ui.edit.edit-mode", "Edit > Edit mode (off = read-only)", On(EditModeItem, OnToggleEditMode), On(TbEditMode, OnToggleEditMode));
            Add("ui.edit.undo", "Edit > Undo", On(UndoItem, OnUndo), On(TbUndo, OnUndo));
            Add("ui.edit.redo", "Edit > Redo", On(RedoItem, OnRedo), On(TbRedo, OnRedo));
            Add("ui.edit.delete-picked-item", "Edit > Delete picked item", On(DeleteItem, OnDelete));
            Add("ui.edit.fix-the-picked-signal-s", "Edit > Fix the picked signal's wire path", On(FixWireItem, OnFixWire));
            Add("ui.edit.route-the-picked-signal-automatically", "Edit > Route the picked signal automatically again", On(FreeWireItem, OnFreeWire));
            Add("ui.edit.turn-the-picked-chip.turned-round", "Edit > Turn the picked chip > Turned round", On(UiEditTurnThePickedChipTurnedRound, OnTurnChip));
            Add("ui.edit.turn-the-picked-chip.never-turned", "Edit > Turn the picked chip > Never turned", On(UiEditTurnThePickedChipNeverTurned, OnTurnChip));
            Add("ui.edit.turn-the-picked-chip.the-layout-decides", "Edit > Turn the picked chip > The layout decides", On(UiEditTurnThePickedChipTheLayoutDecides, OnTurnChip));
            Add("ui.edit.draw-a-wire-path-by", "Edit > Draw a wire path by hand", On(DrawWireItem, OnDrawWire));
            Add("ui.edit.add-passive-part", "Edit > Add passive part...", On(AddPassiveItem, OnAddPassive));
            Add("ui.edit.new-bus", "Edit > New bus...", On(NewBusItem, OnNewBus), On(TbBus, OnNewBus));
            Add("ui.edit.make-block-from-the-picked", "Edit > Make block from the picked parts...", On(MakeBlockItem, OnMakeBlock), On(TbMakeBlock, OnMakeBlock));
            Add("ui.edit.up-one-level", "Edit > Up one level", On(UpLevelItem, OnUpLevel), On(TbUpLevel, OnUpLevel));
            Add("ui.view.back", "View > Back", On(BackItem, OnBack), On(DetailsBack, OnBack), On(TbBack, OnBack));
            Add("ui.view.forward", "View > Forward", On(ForwardItem, OnForward), On(DetailsForward, OnForward), On(TbForward, OnForward));
            Add("ui.view.nd-1976-symbols", "View > ND 1976 symbols", On(NdStyleItem, OnNdStyle));
            Add("ui.view.modern-symbols", "View > Modern symbols", On(ModernStyleItem, OnModernStyle));
            Add("ui.view.show-pin-numbers", "View > Show pin numbers", On(PinNumbersItem, OnTogglePinNumbers), On(TbPinNumbers, OnTogglePinNumbers));
            Add("ui.view.show-board-positions", "View > Show board positions", On(BoardPositionsItem, OnToggleBoardPositions), On(TbBoardPositions, OnToggleBoardPositions));
            Add("ui.view.show-port-arrows", "View > Show port arrows", On(PortArrowsItem, OnTogglePortArrows), On(TbPortArrows, OnTogglePortArrows));
            Add("ui.view.show-supply-ports", "View > Show supply ports (GND, +5V, H)", On(SupplyPortsItem, OnToggleSupplyPorts));
            Add("ui.view.show-buses", "View > Show buses", On(ShowBusesItem, OnToggleShowBuses), On(TbShowBuses, OnToggleShowBuses));
            Add("ui.view.show-the-scan-behind-the", "View > Show the scan behind the drawing", On(ScanBehindItem, OnToggleScanBehind));
            Add("ui.view.settings", "View > Settings...", On(SettingsItem, OnSettings));
            Add("ui.view.fit-to-window", "View > Fit to window", On(UiViewFitToWindow, OnFit), On(TbFit, OnFit));
            Add("ui.view.card-overview", "View > Card overview", On(OverviewItem, OnViewItem));
            Add("ui.view.next-page", "View > Next page", On(NextPageItem, OnNextPage));
            Add("ui.view.previous-page", "View > Previous page", On(PreviousPageItem, OnPreviousPage));
            Add("ui.view.split-crowded-pages-automatically", "View > Split crowded pages automatically", On(SplitPagesItem, OnToggleSplitPages));
            Add("ui.view.drawing", "View > Drawing", On(UiViewDrawing, OnViewItem), On(TbViewDrawing, OnViewButton));
            Add("ui.view.original-page", "View > Original page", On(UiViewOriginalPage, OnViewItem), On(TbViewOriginal, OnViewButton));
            Add("ui.view.pcb-front", "View > PCB front (component side)", On(UiViewPcbFront, OnViewItem), On(TbViewFront, OnViewButton));
            Add("ui.view.whole-card", "View > Whole card", On(UiViewWholeCard, OnViewItem), On(TbViewCard, OnViewButton));
            Add("ui.view.whole-card-ports-face-the", "View > Whole card: ports face the blocks they join", On(PlanePortsFaceItem, OnTogglePlanePortsFace));
            Add("ui.view.pcb-back", "View > PCB back (solder side)", On(UiViewPcbBack, OnViewItem), On(TbViewBack, OnViewButton));
            Add("ui.view.chip-boxes-on-the-photos", "View > Chip boxes on the photos", On(ChipBoxesItem, OnChipBoxesItem), On(TbChipBoxes, OnToggleChipBoxes));
            Add("ui.view.board-corners-on-the-photos", "View > Board corners on the photos", On(BoardCornersItem, OnBoardCornersItem), On(TbBoardCorners, OnToggleBoardCorners));
            Add("ui.view.edge-fingers-on-the-photos", "View > Edge fingers on the photos", On(EdgeFingersItem, OnEdgeFingersItem), On(TbEdgeFingers, OnToggleEdgeFingers));
            Add("ui.simulate.logic-only", "Simulate > Logic only (every gate at once, no delays)", On(SimLogicOnlyItem, OnToggleLogicOnly));
            Add("ui.simulate.bus-panel", "Simulate > Bus panel...", On(BusPanelItem, OnBusPanel));
            Add("ui.help.about-retroschematic", "Help > About RetroSchematic...", On(AboutItem, OnAbout));
            Add("ui.side.search-clear", "Clear the search", On(SearchClear, OnSearchClear));
            Add("ui.details.review-chip-out", "Own window", On(ReviewChipOut, OnReviewChipOut));
            Add("ui.details.fit", "Fit", On(UiDetailsFit, OnReviewChipFit));
            Add("ui.view.grid-on-the-photos", "Draw the board grid (column numbers, row letters, lines) on the PCB photos", On(TbBoardGrid, OnToggleBoardGrid));
            Add("ui.board.rows-accept", "PCB front > Grid, edit mode: save the row lines shown (suggested from the drawing's chip codes) as the card's board rows", On(TbAcceptRows, OnAcceptRows));
            Add("ui.photo-chip.find", "Find the chip bodies on the photo shown again", On(PhotoChipFind, OnPhotoChipFind));
            Add("ui.photo-chip.clear", "Remove every box not checked yet on the photo shown (the decided ones stay); one undo step", On(PhotoChipClear, OnPhotoChipClear));
            Add("ui.photo-chip.accept", "Accept the chip picked on the photo, with the type in the Type field", On(PhotoChipAccept, OnPhotoChipAccept));
            Add("ui.photo-chip.reject", "Reject the chip picked on the photo", On(PhotoChipReject, OnPhotoChipReject));
            Add("ui.photo-chip.reset", "Take back the verdict on the chip picked on the photo", On(PhotoChipReset, OnPhotoChipReset));
            Add("ui.photo-chip.fix", "Fix the box of the chip picked on the photo: the next drag moves, sizes or redraws it", On(PhotoChipFix, OnPhotoChipFix));
            Add("ui.photo-chip.add", "Add a chip the finder missed: the next drag on the photo draws its box", On(PhotoChipAdd, OnPhotoChipAdd));
            Add("ui.photo-chip.next", "Pick the next chip on the photo not checked", On(PhotoChipNext, OnPhotoChipNext));
            Add("ui.review.photo.chip", "Zoom the board photo in on the box's position again", On(ReviewPhotoChip, OnReviewPhotoChip));
            Add("ui.review.photo.board", "Show the whole board photo", On(ReviewPhotoAll, OnReviewPhotoAll));
            Add("ui.details.review-logical", "Logical", On(ReviewLogical, OnReviewChipWay), On(ReviewPhysical, OnReviewChipWay), On(ReviewGates, OnReviewChipWay));
            Add("ui.details.photo-chip-way", "Chip on the photo: logical or physical", On(PhotoChipLogical, OnPhotoChipWay), On(PhotoChipPhysical, OnPhotoChipWay));
            Add("ui.details.add", "Add", On(UiDetailsAdd, OnBusAdd));
            Add("ui.details.remove-picked", "Remove picked", On(UiDetailsRemovePicked, OnBusRemove));
            Add("ui.details.redraw-path", "Redraw path", On(UiDetailsRedrawPath, OnBusRedraw));
            Add("ui.details.delete-bus", "Delete bus", On(UiDetailsDeleteBus, OnBusDelete));
            Add("ui.details.save-signal-text", "Save signal text", On(UiDetailsSaveSignalText, OnSignalTextSave));
            Add("ui.tool.select", "Select: click to pick, drag a chip to move it (in edit mode)", On(TbSelect, OnToolSelect));
            Add("ui.tool.place", "Place chip: pick the type in the box on the right, then click on the sheet (edit mode)", On(TbPlace, OnToolPlace));
            Add("ui.tool.wire", "Wire: drag from one pin to another (edit mode)", On(TbWire, OnToolWire));
            Add("ui.tool.trace", "Trace: click a wire, label or pin to show the whole signal; Esc or empty paper clears. Works in read-only mode.", On(TbTrace, OnToolTrace));
            Add("ui.zoom.zoom-in", "Zoom in", On(TbZoomIn, OnZoomIn));
            Add("ui.zoom.zoom-out", "Zoom out", On(TbZoomOut, OnZoomOut));
            Add("ui.sim.run", "Run the logic simulation on this sheet: time goes on by itself, signals take their value colours (0, 1, X, Z, conflict), the sheet is read-only, and a click on a connector pin or a signal sets it to 1 or 0", On(TbRun, OnSimRun));
            Add("ui.sim.pause", "Pause the simulation; the values stay on the drawing", On(TbPause, OnSimPause));
            Add("ui.sim.step", "One step of the simulation (10 ns); starts it when it is not running", On(TbStep, OnSimStep));
            Add("ui.sim.reset", "End the simulation: the colours go and editing comes back; the next Run or Step starts again from time 0", On(TbReset, OnSimReset));
            Add("ui.sim.plot", "Signal plot: pick signals and see their levels over time (logic analyser view)", On(TbPlot, OnSignalPlot));
            Add("ui.page.context-bar-close", "Close this bar (Esc); it comes back with the next view", On(ContextBarClose, OnCloseContextBar));
            Add("ui.page.card-show-all", "Show all", On(CardShowAll, OnCardShowAll));
            Add("ui.page.card-hide-all", "Hide all", On(CardHideAll, OnCardHideAll));
            Add("ui.page.card-previous", "Go to the previous shown block (Left arrow)", On(CardPrevious, OnCardPrevious));
            Add("ui.page.card-next", "Go to the next shown block (Right arrow)", On(CardNext, OnCardNext));
            Add("ui.page.original-previous", "Previous original page (Left arrow)", On(OriginalPrevious, OnOriginalPrevious));
            Add("ui.page.original-next", "Next original page (Right arrow)", On(OriginalNext, OnOriginalNext));
            Add("ui.page.page-by-hand", "Pick by hand", On(PageByHand, OnPageByHand));
            Add("ui.page.analyse", "Analyse page", On(AnalyseButton, OnAnalysePage));
            Add("ui.page.side-by-side", "Add a chip box for each chip drawn side by side with a chip box, on every page", On(SideBySideButton, OnSideBySide));
            Add("ui.page.wire-assist", "Wire assist", On(WireAssist, OnWireAssist));
            Add("ui.page.draw-box", "Draw box", On(DrawBox, OnDrawBox));
            Add("ui.page.review-toggle", "Check chip boxes", On(ReviewToggle, OnReviewToggle));
            Add("ui.page.accept-find", "Accept", On(AcceptFindButton, OnAcceptFind));
            Add("ui.page.store-box", "Store", On(StoreBoxButton, OnStoreBox));
            Add("ui.page.remove-box", "Remove", On(RemoveBoxButton, OnRemoveBox));
            Add("ui.page.connect-pin", "Connect", On(ConnectPinButton, OnConnectPin));
            Add("ui.page.review-least-certain", "Least certain first", On(ReviewLeastCertain, OnReviewLeastCertain));
            Add("ui.page.review-hide-accepted", "Hide accepted", On(ReviewHideAccepted, OnReviewHideAccepted));
            Add("ui.page.review-accept", "Accept", On(ReviewAccept, OnReviewAccept));
            Add("ui.page.review-reject", "Reject", On(ReviewReject, OnReviewReject));
            Add("ui.page.review-fix", "Fix", On(ReviewFix, OnReviewFix));
            Add("ui.page.review-reset", "Not checked", On(ReviewReset, OnReviewReset));
            Add("ui.page.review-add-chip", "Add chip", On(ReviewAddChip, OnReviewAddChip));
            Add("ui.page.review-add-gate", "Add gate", On(ReviewAddGate, OnReviewAddGate));
            Add("ui.page.review-add-pin", "Add pin number", On(ReviewAddPin, OnReviewAddPin));
            Add("ui.page.review-add-code", "Add code", On(ReviewAddCode, OnReviewAddCode));
        }
    }
}
