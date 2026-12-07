import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

/// An icon's drawing: Hugeicons' shapes (SVG elements as data). Draw one
/// with [AppIcon].
typedef AppIconData = List<List<dynamic>>;

/// Every icon the app shows, by what it means. Screens use these, never a
/// library's icons directly, so the icon set is chosen in this one file
/// (`tool/check_icons.dart` keeps it that way).
///
/// Icons are Hugeicons' free stroke-rounded set. It has no filled style, so
/// the few shapes whose fill means something (a holiday's star, a full
/// moon's dot, a filled square) are its outlines filled in.
abstract final class AppIcons {
  static const AppIconData add = HugeIcons.strokeRoundedAdd01;
  static const AppIconData addCircle = HugeIcons.strokeRoundedAddCircle;
  static const AppIconData agenda = HugeIcons.strokeRoundedViewAgenda;
  static const AppIconData alignBottom = HugeIcons.strokeRoundedAlignBottom;
  static const AppIconData alignCenterH =
      HugeIcons.strokeRoundedAlignHorizontalCenter;
  static const AppIconData alignCenterV =
      HugeIcons.strokeRoundedAlignVerticalCenter;
  static const AppIconData alignLeft = HugeIcons.strokeRoundedAlignLeft;
  static const AppIconData alignMiddle =
      HugeIcons.strokeRoundedAlignVerticalJustifyCenter;
  static const AppIconData alignRight = HugeIcons.strokeRoundedAlignRight;
  static const AppIconData alignToTop =
      HugeIcons.strokeRoundedAlignVerticalJustifyStart;
  static const AppIconData alignTop = HugeIcons.strokeRoundedAlignTop;
  static const AppIconData apps = HugeIcons.strokeRoundedDashboardSquare01;
  static const AppIconData arrowDown = HugeIcons.strokeRoundedArrowDown02;
  static const AppIconData arrowDownRight =
      HugeIcons.strokeRoundedArrowDownRight01;
  static const AppIconData arrowRight = HugeIcons.strokeRoundedArrowRight02;
  static const AppIconData arrowUp = HugeIcons.strokeRoundedArrowUp02;
  static const AppIconData arrowUpLeft = HugeIcons.strokeRoundedArrowUpLeft01;
  static const AppIconData arrowUpRight = HugeIcons.strokeRoundedArrowUpRight01;
  static const AppIconData aspectRatio = HugeIcons.strokeRoundedAspectRatio;
  static const AppIconData back = HugeIcons.strokeRoundedArrowLeft02;
  static const AppIconData backChevron = HugeIcons.strokeRoundedArrowLeft01;
  static const AppIconData backup = HugeIcons.strokeRoundedDatabaseRestore;
  static const AppIconData bell = HugeIcons.strokeRoundedNotification02;
  static const AppIconData book = HugeIcons.strokeRoundedBookOpen01;
  static const AppIconData bookmarkAdd = HugeIcons.strokeRoundedBookmarkAdd02;
  static const AppIconData bringFront =
      HugeIcons.strokeRoundedLayerBringToFront;
  static const AppIconData bug = HugeIcons.strokeRoundedBug01;
  static const AppIconData cake = HugeIcons.strokeRoundedBirthdayCake;
  static const AppIconData calendar = HugeIcons.strokeRoundedCalendar01;
  static const AppIconData calendarMonth = HugeIcons.strokeRoundedCalendar03;
  static const AppIconData camera = HugeIcons.strokeRoundedCamera01;
  static const AppIconData carousel = HugeIcons.strokeRoundedCarouselHorizontal;
  static const AppIconData category = HugeIcons.strokeRoundedShapes;
  static const AppIconData celebration = HugeIcons.strokeRoundedParty;
  static const AppIconData check = HugeIcons.strokeRoundedTick02;
  static const AppIconData checkCircle =
      HugeIcons.strokeRoundedCheckmarkCircle02;
  static const AppIconData checkCircleFilled =
      HugeIcons.strokeRoundedCheckmarkCircle02;
  static const AppIconData chevronLeft = HugeIcons.strokeRoundedArrowLeft01;
  static const AppIconData chevronRight = HugeIcons.strokeRoundedArrowRight01;
  static const AppIconData circle = HugeIcons.strokeRoundedCircle;
  static const AppIconData clock = HugeIcons.strokeRoundedClock01;
  static const AppIconData close = HugeIcons.strokeRoundedCancel01;
  static const AppIconData cloudOff = HugeIcons.strokeRoundedCloudOff;
  static const AppIconData cloudUpload = HugeIcons.strokeRoundedCloudUpload;
  static const AppIconData collapse = HugeIcons.strokeRoundedArrowUp01;
  static const AppIconData construction = HugeIcons.strokeRoundedConstruction;
  static const AppIconData copy = HugeIcons.strokeRoundedCopy01;
  static const AppIconData countdown = HugeIcons.strokeRoundedHourglass;
  static const AppIconData crop = HugeIcons.strokeRoundedCrop;
  static const AppIconData dateRange = HugeIcons.strokeRoundedCalendar04;
  static const AppIconData delete = HugeIcons.strokeRoundedDelete02;
  static const AppIconData desktop = HugeIcons.strokeRoundedComputer;
  static const AppIconData diamond = HugeIcons.strokeRoundedDiamond01;
  static const AppIconData distributeH =
      HugeIcons.strokeRoundedDistributeHorizontalCenter;
  static const AppIconData distributeV =
      HugeIcons.strokeRoundedDistributeVerticalCenter;
  static const AppIconData document = HugeIcons.strokeRoundedFile01;
  static const AppIconData donation = HugeIcons.strokeRoundedGivePill;
  static const AppIconData download = HugeIcons.strokeRoundedDownload04;
  static const AppIconData drag = HugeIcons.strokeRoundedDragDropVertical;
  static const AppIconData dropDown = HugeIcons.strokeRoundedArrowDown01;
  static const AppIconData edit = HugeIcons.strokeRoundedEdit02;
  static const AppIconData editNote = HugeIcons.strokeRoundedNoteEdit;
  static const AppIconData error = HugeIcons.strokeRoundedAlertCircle;
  static const AppIconData event = HugeIcons.strokeRoundedCalendar03;
  static const AppIconData eventDone = HugeIcons.strokeRoundedCalendarCheckIn01;
  static const AppIconData eventList = HugeIcons.strokeRoundedTaskDaily01;
  static const AppIconData eventNote = HugeIcons.strokeRoundedCalendar02;
  static const AppIconData eventOff = HugeIcons.strokeRoundedCalendarRemove01;
  static const AppIconData eventRepeat = HugeIcons.strokeRoundedCalendarSync;
  static const AppIconData expand = HugeIcons.strokeRoundedArrowDown01;
  static const AppIconData eyedropper = HugeIcons.strokeRoundedColorPicker;
  static const AppIconData family = HugeIcons.strokeRoundedUserGroup;
  static const AppIconData fit = HugeIcons.strokeRoundedFullScreen;
  static const AppIconData flag = HugeIcons.strokeRoundedFlag02;
  static const AppIconData flame = HugeIcons.strokeRoundedFire;
  static const AppIconData flight = HugeIcons.strokeRoundedAirplane01;
  static const AppIconData folder = HugeIcons.strokeRoundedFolder01;
  static const AppIconData food = HugeIcons.strokeRoundedRestaurant01;
  static const AppIconData globe = HugeIcons.strokeRoundedGlobe02;
  static const AppIconData grid = HugeIcons.strokeRoundedDashboardSquare02;
  static const AppIconData heart = HugeIcons.strokeRoundedFavouriteCircle;
  static const AppIconData hexagon = HugeIcons.strokeRoundedHexagon;
  static const AppIconData hide = HugeIcons.strokeRoundedViewOff;
  static const AppIconData holidayBreak = HugeIcons.strokeRoundedBeach;
  static const AppIconData home = HugeIcons.strokeRoundedHome01;
  static const AppIconData image = HugeIcons.strokeRoundedImage01;
  static const AppIconData info = HugeIcons.strokeRoundedInformationCircle;
  static const AppIconData insights = HugeIcons.strokeRoundedChartLineData02;
  static const AppIconData keyboard = HugeIcons.strokeRoundedKeyboard;
  static const AppIconData label = HugeIcons.strokeRoundedTag01;
  static const AppIconData layers = HugeIcons.strokeRoundedLayers01;
  static const AppIconData line = HugeIcons.strokeRoundedMinusSign;
  static const AppIconData link = HugeIcons.strokeRoundedLink01;
  static const AppIconData list = HugeIcons.strokeRoundedLeftToRightListBullet;
  static const AppIconData lock = HugeIcons.strokeRoundedSquareLock02;
  static const AppIconData magic = HugeIcons.strokeRoundedMagicWand01;
  static const AppIconData meditation = HugeIcons.strokeRoundedYoga01;
  static const AppIconData merit = HugeIcons.strokeRoundedFlower;
  static const AppIconData monthView = HugeIcons.strokeRoundedGridView;
  static const AppIconData moon = HugeIcons.strokeRoundedMoon02;
  static const AppIconData moonStars = HugeIcons.strokeRoundedMoon01;
  static const AppIconData more = HugeIcons.strokeRoundedMoreHorizontal;
  static const AppIconData moreVertical = HugeIcons.strokeRoundedMoreVertical;
  static const AppIconData move = HugeIcons.strokeRoundedArrowAllDirection;
  static const AppIconData note = HugeIcons.strokeRoundedStickyNote01;
  static const AppIconData octagon = HugeIcons.strokeRoundedOctagon;
  static const AppIconData openExternal = HugeIcons.strokeRoundedLinkSquare02;
  static const AppIconData openFile = HugeIcons.strokeRoundedFolderOpen;
  static const AppIconData palette = HugeIcons.strokeRoundedPaintBoard;
  static const AppIconData pause = HugeIcons.strokeRoundedPause;
  static const AppIconData pentagon = HugeIcons.strokeRoundedPentagon;
  static const AppIconData person = HugeIcons.strokeRoundedUser;
  static const AppIconData personAdd = HugeIcons.strokeRoundedUserAdd01;
  static const AppIconData photos = HugeIcons.strokeRoundedAlbum02;
  static const AppIconData pin = HugeIcons.strokeRoundedPin;
  static const AppIconData play = HugeIcons.strokeRoundedPlay;
  static const AppIconData place = HugeIcons.strokeRoundedLocation01;
  static const AppIconData print = HugeIcons.strokeRoundedPrinter;
  static const AppIconData privacy = HugeIcons.strokeRoundedSecurityCheck;
  static const AppIconData qrCode = HugeIcons.strokeRoundedQrCode;
  static const AppIconData rectangle =
      HugeIcons.strokeRoundedRectangleHorizontal;
  static const AppIconData redo = HugeIcons.strokeRoundedRedo;
  static const AppIconData refresh = HugeIcons.strokeRoundedRefresh;
  static const AppIconData remove = HugeIcons.strokeRoundedMinusSign;
  static const AppIconData removeCircle =
      HugeIcons.strokeRoundedMinusSignCircle;
  static const AppIconData rename = HugeIcons.strokeRoundedPencilEdit02;
  static const AppIconData repeat = HugeIcons.strokeRoundedRepeat;
  static const AppIconData reset = HugeIcons.strokeRoundedRotateLeft01;
  static const AppIconData restore = HugeIcons.strokeRoundedArchiveRestore;
  static const AppIconData rotate = HugeIcons.strokeRoundedRotateClockwise;
  static const AppIconData ruler = HugeIcons.strokeRoundedRuler;
  static const AppIconData save = HugeIcons.strokeRoundedDownload04;
  static const AppIconData school = HugeIcons.strokeRoundedMortarboard02;
  static const AppIconData search = HugeIcons.strokeRoundedSearch01;
  static const AppIconData searchOff = HugeIcons.strokeRoundedSearchRemove;
  static const AppIconData selectMany = HugeIcons.strokeRoundedCheckList;
  static const AppIconData send = HugeIcons.strokeRoundedSent;
  static const AppIconData sendBack = HugeIcons.strokeRoundedLayerSendToBack;
  static const AppIconData settings = HugeIcons.strokeRoundedSettings01;
  static const AppIconData share = HugeIcons.strokeRoundedShare08;
  static const AppIconData shield = HugeIcons.strokeRoundedShield01;
  static const AppIconData shopping = HugeIcons.strokeRoundedShoppingCart01;
  static const AppIconData show = HugeIcons.strokeRoundedView;
  static const AppIconData sparkles = HugeIcons.strokeRoundedSparkles;
  static const AppIconData sports = HugeIcons.strokeRoundedFootball;
  static const AppIconData squareOutline = HugeIcons.strokeRoundedSquare;
  static const AppIconData star = HugeIcons.strokeRoundedStar;
  static const AppIconData stop = HugeIcons.strokeRoundedStop;
  static const AppIconData studio = HugeIcons.strokeRoundedPaintBrush02;
  static const AppIconData sun = HugeIcons.strokeRoundedSun03;
  static const AppIconData sunrise = HugeIcons.strokeRoundedSunrise;
  static const AppIconData timer = HugeIcons.strokeRoundedTimer02;
  static const AppIconData swap =
      HugeIcons.strokeRoundedArrowDataTransferHorizontal;
  static const AppIconData sync = HugeIcons.strokeRoundedRefreshCcw;
  static const AppIconData taskDone = HugeIcons.strokeRoundedTaskDone01;
  static const AppIconData temple = HugeIcons.strokeRoundedChinaTemple;
  static const AppIconData text = HugeIcons.strokeRoundedTextFont;
  static const AppIconData textCenter = HugeIcons.strokeRoundedTextAlignCenter;
  static const AppIconData textLarger = HugeIcons.strokeRoundedAArrowUp;
  static const AppIconData textLeft = HugeIcons.strokeRoundedTextAlignLeft;
  static const AppIconData textRight = HugeIcons.strokeRoundedTextAlignRight;
  static const AppIconData textSize = HugeIcons.strokeRoundedTextFont;
  static const AppIconData textSmaller = HugeIcons.strokeRoundedAArrowDown;
  static const AppIconData today = HugeIcons.strokeRoundedCalendar04;
  static const AppIconData translate = HugeIcons.strokeRoundedTranslate;
  static const AppIconData triangle = HugeIcons.strokeRoundedTriangle;
  static const AppIconData tune = HugeIcons.strokeRoundedSlidersHorizontal;
  static const AppIconData undo = HugeIcons.strokeRoundedUndo;
  static const AppIconData unlink = HugeIcons.strokeRoundedUnlink02;
  static const AppIconData unlock = HugeIcons.strokeRoundedSquareUnlock02;
  static const AppIconData update = HugeIcons.strokeRoundedDownload05;
  static const AppIconData verified = HugeIcons.strokeRoundedCheckmarkBadge01;
  static const AppIconData warning = HugeIcons.strokeRoundedAlert02;
  static const AppIconData watch = HugeIcons.strokeRoundedSmartWatch01;
  static const AppIconData weekView = HugeIcons.strokeRoundedCalendar02;
  static const AppIconData widgets = HugeIcons.strokeRoundedDashboardCircle;
  static const AppIconData work = HugeIcons.strokeRoundedBriefcase01;

  // Filled from the outline: a fill on every shape.
  static final AppIconData circleFilled = _filled(
    HugeIcons.strokeRoundedCircle,
  );
  static final AppIconData squareFilled = _filled(
    HugeIcons.strokeRoundedSquare,
  );
  static final AppIconData starFilled = _filled(HugeIcons.strokeRoundedStar);
}

AppIconData _filled(AppIconData icon) => [
  for (final element in icon)
    [
      element[0],
      {...(element[1] as Map<String, dynamic>), 'fill': 'currentColor'},
    ],
];

/// Draws an [AppIconData], like [Icon] does for icon fonts: the size and
/// colour come from the surrounding [IconTheme] unless given.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.strokeWidth,
    this.semanticLabel,
  });

  /// Nothing is drawn when null, as with [Icon].
  final AppIconData? icon;
  final double? size;
  final Color? color;

  /// Line width in the icon's 24-unit grid; Hugeicons draws at 1.5.
  final double? strokeWidth;

  /// Read out by screen readers; without it the icon is decorative.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final side = size ?? IconTheme.of(context).size ?? 24;
    final data = icon;
    if (data == null) return SizedBox.square(dimension: side);
    final drawn = HugeIcon(
      icon: data,
      size: side,
      color: color,
      strokeWidth: strokeWidth,
    );
    // As Icon does: keep the drawing at its size, centred, when the
    // parent forces a bigger box (a row's coloured tile).
    final boxed = SizedBox.square(
      dimension: side,
      child: Center(child: drawn),
    );
    return semanticLabel == null
        ? ExcludeSemantics(child: boxed)
        : Semantics(label: semanticLabel, child: boxed);
  }
}
