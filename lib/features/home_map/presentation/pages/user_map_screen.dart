import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:saham_app/features/barcode/presentation/pages/barcode_scanner_screen.dart';
import 'package:saham_app/features/barcode/presentation/pages/checking_balance_screen.dart';
import 'dart:async';
import 'dart:ui';

import '../../data/models/step_data.dart';
import '../widgets/bubble_arrow_painter.dart';
import '../widgets/scooter_card.dart';
import '../widgets/action_banners.dart';
import '../widgets/map_ui_components.dart';

class UserMapScreen extends StatefulWidget {
  const UserMapScreen({super.key});

  @override
  State<UserMapScreen> createState() => _UserMapScreenState();
}

class _UserMapScreenState extends State<UserMapScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  Set<Marker> _markers = {};

  final GlobalKey _locationButtonKey = GlobalKey();
  final GlobalKey _howToUseKey = GlobalKey();
  final GlobalKey _scanCardKey = GlobalKey();
  final GlobalKey _expandedCardKey = GlobalKey();

  int _currentStepIndex = 0;
  String? _selectedScooterId;
  Rect? _targetRect;
  Timer? _refreshTimer;

  static const CameraPosition _initialPosition =
      CameraPosition(target: LatLng(21.4225, 39.8262), zoom: 16.0);

  @override
  void initState() {
    super.initState();
    _loadScooters();
    _refreshTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_currentStepIndex != -1) _updateTargetRect();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _updateTargetRect() {
    GlobalKey? currentKey;
    if (_currentStepIndex == 0) currentKey = _locationButtonKey;
    if (_currentStepIndex == 2) currentKey = _howToUseKey;
    if (_currentStepIndex == 3) currentKey = _scanCardKey;
    if (_currentStepIndex == 4) currentKey = _expandedCardKey;

    Rect? newRect;
    final Size size = MediaQuery.of(context).size;

    if (_currentStepIndex == 1) {
      newRect =
          Rect.fromLTWH((size.width / 2) - 25, (size.height / 2) - 40, 50, 50);
    } else if (currentKey != null) {
      final RenderBox? renderBox =
          currentKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final position = renderBox.localToGlobal(Offset.zero);
        newRect = position & renderBox.size;
      }
    }

    if (newRect != _targetRect) setState(() => _targetRect = newRect);
  }

  void _loadScooters() {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('scooter_1'),
          position: const LatLng(21.4225, 39.8262),
          icon: BitmapDescriptor.defaultMarkerWithHue(180.0),
          onTap: () => setState(() => _selectedScooterId = 'scooter_1'),
        )
      };
    });
  }

  void _nextStep() {
    setState(() {
      if (_currentStepIndex < 4)
        _currentStepIndex++;
      else
        _currentStepIndex = -1;
    });
    _targetRect = null;
  }

  void _prevStep() {
    setState(() {
      if (_currentStepIndex > 0) _currentStepIndex--;
    });
    _targetRect = null;
  }

  void _restartTour() {
    setState(() {
      _currentStepIndex = 0;
      _targetRect = null;
      _selectedScooterId = null;
    });
  }

  void _navigateToBarcodeScanner() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const BarcodeScannerScreen()),
    );
  }

  void _navigateToCheckingBalance() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CheckingBalanceScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    bool isTourActive = _currentStepIndex != -1;
    const String yellowScooterImg = 'assets/images/scooter_marker_yellow.png';

    final List<StepData> stepsData = [
      StepData(
          title: "اضغط هنا عشان تروح على موقعك",
          tooltipPosition: TooltipPosition.top,
          highlightWidget: MapUIComponents.circleButton(Icons.near_me_outlined),
          shape: BoxShape.circle),
      StepData(
          title: "أول ما تلاقي سكوتر قريب منك، اضغط عليه عشان تشوف كل تفاصيله",
          tooltipPosition: TooltipPosition.top,
          highlightWidget: Image.asset(yellowScooterImg),
          shape: BoxShape.circle),
      StepData(
          title: "اضغط هنا عشان تعرف كيف تستخدم التطبيق و حجز سكوتر",
          tooltipPosition: TooltipPosition.bottom,
          highlightWidget: MapUIComponents.buildHowToUseButton(),
          shape: BoxShape.rectangle),
      StepData(
          title: "امسح الباركود الموجود على السكوتر للحجز و استخدامه",
          tooltipPosition: TooltipPosition.top,
          highlightWidget: ScooterWidgets.buildScanCard(
              isActive: true,
              scooterName: "Scooter #12",
              imagePath: yellowScooterImg,
              onScanTap: _navigateToBarcodeScanner),
          shape: BoxShape.rectangle,
          forceArrowXOffset: 54.0),
      StepData(
          title:
              "شوف الخيارات الإضافية للسكوتر من صوت التنبيهات و الموقع و إبلاغ",
          tooltipPosition: TooltipPosition.bottom,
          highlightWidget: ScooterWidgets.buildExpandedCard(
              onStartRide: () {}, onOptions: () {}),
          shape: BoxShape.rectangle,
          forceArrowXOffset: 70.0),
    ];

    StepData? currentStepData =
        (isTourActive && _currentStepIndex < stepsData.length)
            ? stepsData[_currentStepIndex]
            : null;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          GoogleMap(
              mapType: MapType.normal,
              initialCameraPosition: _initialPosition,
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              markers: _markers,
              onMapCreated: (c) => _controller.complete(c),
              onTap: (l) => setState(() => _selectedScooterId = null)),
          if (isTourActive) ...[
            Positioned(
                bottom: size.height * 0.40,
                left: 20,
                child: Container(
                    key: _locationButtonKey,
                    child:
                        MapUIComponents.circleButton(Icons.near_me_outlined))),
            Positioned(
                top: 56,
                left: 20,
                right: 20,
                child: MapUIComponents.buildTopBar(
                    onHelpTap: _restartTour, btnKey: _howToUseKey)),
            if (_currentStepIndex == 3)
              Positioned(
                  bottom: 110,
                  left: 20,
                  right: 20,
                  child: Container(
                      key: _scanCardKey,
                      child: ScooterWidgets.buildScanCard(
                          isActive: true,
                          scooterName: "Scooter #12",
                          imagePath: yellowScooterImg,
                          onScanTap: _navigateToBarcodeScanner))),
            if (_currentStepIndex == 4)
              Positioned(
                  bottom: 220,
                  left: 20,
                  right: 20,
                  child: Container(
                      key: _expandedCardKey,
                      child: ScooterWidgets.buildExpandedCard(
                          onStartRide: () {}, onOptions: () {}))),
            Positioned.fill(
                child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                    child: Container(color: Colors.black.withOpacity(0.6)))),
            if (_targetRect != null && currentStepData != null) ...[
              Positioned(
                  top: _targetRect!.top,
                  left: _targetRect!.left,
                  width: _targetRect!.width,
                  height: _targetRect!.height,
                  child: IgnorePointer(child: currentStepData.highlightWidget)),
              Positioned(
                  top: (currentStepData.tooltipPosition == TooltipPosition.top
                      ? _targetRect!.top - 150
                      : _targetRect!.bottom + 15),
                  left: 20,
                  right: 20,
                  child: CustomPaint(
                      painter: BubbleArrowPainter(
                          color: Colors.white,
                          position: currentStepData.tooltipPosition,
                          targetCenter: _targetRect!.center,
                          screenWidth: size.width,
                          bubbleHorizontalPadding: 20,
                          forceArrowXOffset: currentStepData.forceArrowXOffset,
                          targetRectLeft: _targetRect!.left),
                      child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16)),
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                            Text(currentStepData.title,
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                    fontFamily: 'Norsal',
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 16),
                            Directionality(
                                textDirection: TextDirection.rtl,
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      if (_currentStepIndex > 0)
                                        GestureDetector(
                                            onTap: _prevStep,
                                            child: const Text("السابق",
                                                style: TextStyle(
                                                    color: Colors.grey,
                                                    fontWeight:
                                                        FontWeight.bold)))
                                      else
                                        const SizedBox(),
                                      GestureDetector(
                                          onTap: _nextStep,
                                          child: Text(
                                              _currentStepIndex == 4
                                                  ? "ابدأ الآن"
                                                  : "التالي",
                                              style: const TextStyle(
                                                  color: Color(0xFF26A9E0),
                                                  fontWeight: FontWeight.bold)))
                                    ]))
                          ]))))
            ]
          ],
          if (!isTourActive) ...[
            Positioned(
                top: 56,
                left: 20,
                right: 20,
                child: MapUIComponents.buildTopBar(
                    onHelpTap: _restartTour, btnKey: _howToUseKey)),
            AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                bottom: _selectedScooterId != null ? 350 : 200,
                left: 20,
                child: Column(children: [
                  MapUIComponents.circleButton(Icons.near_me_outlined),
                  const SizedBox(height: 12),
                  MapUIComponents.circleButton(Icons.layers_outlined)
                ])),
            if (_selectedScooterId != null)
              Positioned(
                  bottom: 130,
                  left: 20,
                  right: 20,
                  child: ScooterWidgets.buildExpandedCard(
                      onStartRide: _navigateToCheckingBalance,
                      onOptions: () =>
                          MapUIComponents.showOptionsModal(context))),
            AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                bottom: _selectedScooterId != null ? 480 : 130,
                left: 20,
                right: 20,
                child: _selectedScooterId != null
                    ? ActionBanners.buildGroupRide()
                    : ActionBanners.buildNormal()),
            Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: MapUIComponents.buildBottomNavBar(
                    onBarcodeTap: _navigateToBarcodeScanner)),
          ]
        ],
      ),
    );
  }
}
