import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../widgets/bottomsheets/select_location_bottom_sheet.dart';
import '../widgets/scanner_barcode_lable.dart';
import '../widgets/scanner_error_widget.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({
    super.key,
    required this.project,
  });

  final Project project;

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController cameraController = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _screenOpened = false;

  @override
  void initState() {
    _screenWasClosed();
    super.initState();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  TubeViewmodel tubeViewmodel = TubeViewmodel();

  void _navigateToTube(String code) async {
    if (mounted) {
      await tubeViewmodel.checkTubeStatus(widget.project, code, context);
    }
  }

  final manualTubeNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    tubeViewmodel = Provider.of<TubeViewmodel>(context);
    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const CustomAppBar(
          backIconColor: Colors.white,
          appbarColor: Colors.transparent,
        ),
        body: Consumer<SyncViewmodel>(
          builder: (context, syncViewmodel, child) {
            return syncViewmodel.isSyncing
                ? const LoaderWidget()
                : Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            MobileScanner(
                              controller: cameraController,
                              errorBuilder: (context, error) {
                                return ScannerErrorWidget(error: error);
                              },
                              onDetect: _foundBarcode,
                              overlayBuilder: (context, constraints) {
                                return Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: ScannedBarcodeLabel(barcodes: cameraController.barcodes),
                                  ),
                                );
                              },
                              // onDetect: _foundBarcode,
                            ),
                            QRScannerOverlay(overlayColour: Colors.black.withValues(alpha:0.5)),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: ChangeNotifierProvider(
                            create: (_) => TubeViewmodel(),
                            child: Wrap(
                              children: [
                                Container(
                                  width: double.maxFinite,
                                  decoration: bottomSheetDecoration(),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: dimen12, left: dimen20, right: dimen20, bottom: dimen30),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: Image.asset("assets/images/line_icon.png"),
                                        ),
                                        const SizedBox(height: dimen20),
                                        Text((code ?? ''),
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: dimen34,
                                                fontFamily: FontFamily.openSans,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                                child: CustomTextField(
                                              maxLength: 7,
                                              textEditingController: manualTubeNumberController,
                                              inputType: TextInputType.number,
                                              hint: StringConsts.enterManually,
                                              textAlign: TextAlign.center,
                                            )),
                                            spacing(width: dimen12),
                                            SizedBox(
                                              width: 131,
                                              child: InkWell(
                                                onTap: () async {
                                                  final tubeNumber = manualTubeNumberController.text;
                                                  if (tubeNumber.isEmpty || tubeNumber.length < tubeNumberLength) {
                                                    if (mounted) {
                                                      showSnackBar(context, StringConsts.pleaseEnterValidTubeNumber);
                                                    }
                                                  } else {
                                                    if (mounted) {
                                                      await tubeViewmodel.checkTubeStatus(widget.project, tubeNumber, context);
                                                    }
                                                  }
                                                },
                                                child: tubeViewmodel.loading
                                                    ? const Center(child: CircularProgressIndicator())
                                                    : ButtonPrimary(buttonTitle: StringConsts.submit),
                                              ),
                                            ),
                                          ],
                                        ),
                                        spacing(height: dimen18),
                                        InkWell(
                                          onTap: () async {
                                            try {
                                              final pickedFile = await ImagePicker().pickImage(
                                                source: ImageSource.gallery,
                                                imageQuality: 100,
                                              );

                                              if (pickedFile != null && mounted) {
                                                await cameraController.stop();

                                                final path = pickedFile.path;
                                                final BarcodeCapture? data = await cameraController.analyzeImage(path);
                                                
                                                if (data != null && data.barcodes.isNotEmpty) {
                                                  _foundBarcode(data);
                                                } else {
                                                  if (context.mounted) {
                                                    showSnackBar(context, StringConsts.noQRCodeFoundInImage);
                                                  }
                                                }
                                                if (mounted) {
                                                  await cameraController.start();
                                                }
                                              }
                                            } catch (e) {
                                              if (context.mounted) {
                                                showSnackBar(context, StringConsts.failedToScanImage);
                                              }
                                              try {
                                                if (mounted) {
                                                  await cameraController.start();
                                                }
                                              } catch (_) {}
                                            }
                                          },
                                          child: ButtonPrimary(
                                            buttonTitle: StringConsts.useExistingPhoto,
                                            buttonColor: greenColor,
                                          ),
                                        ),
                                        spacing(height: dimen16),
                                        InkWell(
                                          onTap: () async {
                                            if (mounted) {
                                              showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return SelectLocationWidget(project: widget.project);
                                                  });
                                            }
                                          },
                                          child: ButtonPrimary(
                                            buttonTitle: StringConsts.barcodeMissing,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            )
                            // FoundScreen(
                            //    project: widget.project,
                            //    value: code ?? '',
                            //    screenClose: _screenWasClosed,
                            //    onPicked: (value) async {
                            //      final BarcodeCapture? data =
                            //          await cameraController.analyzeImage(value);
                            //      if (data != null) {
                            //        _foundBarcode(data);
                            //      }
                            //    },
                            //  )
                            ),
                      ),
                    ],
                  );
          },
        ));
  }

  String? code;
  bool isCodeDetected = false;

  void _foundBarcode(BarcodeCapture barcode) {
    if (!mounted) return;
    
    if (!_screenOpened) {
      code = barcode.barcodes.first.rawValue?.toString() ?? "___";
      
      // Check if the QR code contains only numbers
      final numericRegex = RegExp(r'^[0-9]+$');
      if (!numericRegex.hasMatch(code!)) {
        if (mounted) {
          showSnackBar(context, StringConsts.invalidTubeNumber);
        }
        _screenWasClosed();
        return;
      }
      
      _screenOpened = true;
      if (mounted) {
        setState(() {});
      }
      _screenWasClosed();
    }
    
    if (tubeViewmodel.barcodeProcessing) {
      return;
    }
    tubeViewmodel.setBarcodeProcessing();
    _navigateToTube(code!);
  }

  void _screenWasClosed() {
    _screenOpened = false;
  }
}

class QRScannerOverlay extends StatelessWidget {
  const QRScannerOverlay({super.key, required this.overlayColour});

  final Color overlayColour;

  @override
  Widget build(BuildContext context) {
    // // Changing the size of scanner cutout dependent on the device size.
    double scanArea = (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400) ? 200.0 : 330.0;
    return Stack(
      children: [
        ColorFiltered(
          colorFilter: ColorFilter.mode(overlayColour, BlendMode.srcOut),
          // This one will create the magic
          child: Stack(
            children: [
              Container(
                decoration:
                    const BoxDecoration(color: Colors.red, backgroundBlendMode: BlendMode.dstOut), // This one will handle background + difference out
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
                  height: scanArea - 50,
                  width: scanArea - 50,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: CustomPaint(
            foregroundPainter: BorderPainter(),
            child: SizedBox(
              width: scanArea - 30,
              height: scanArea - 30,
            ),
          ),
        ),
      ],
    );
  }
}

// Creates the white borders
class BorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const width = 10.0;
    const radius = 35.0;
    const tRadius = 3 * radius;
    final rect = Rect.fromLTWH(
      width,
      width,
      size.width - 2 * width,
      size.height - 2 * width,
    );
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(radius));
    const clippingRect0 = Rect.fromLTWH(
      0,
      0,
      tRadius,
      tRadius,
    );
    final clippingRect1 = Rect.fromLTWH(
      size.width - tRadius,
      0,
      tRadius,
      tRadius,
    );
    final clippingRect2 = Rect.fromLTWH(
      0,
      size.height - tRadius,
      tRadius,
      tRadius,
    );
    final clippingRect3 = Rect.fromLTWH(
      size.width - tRadius,
      size.height - tRadius,
      tRadius,
      tRadius,
    );

    final path = Path()
      ..addRect(clippingRect0)
      ..addRect(clippingRect1)
      ..addRect(clippingRect2)
      ..addRect(clippingRect3);

    canvas.clipPath(path);
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = width,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class BarReaderSize {
  static double width = 200;
  static double height = 200;
}

class OverlayWithHolePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black54;
    canvas.drawPath(
        Path.combine(
          PathOperation.difference,
          Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height)),
          Path()
            ..addOval(Rect.fromCircle(center: Offset(size.width - 44, size.height - 44), radius: 40))
            ..close(),
        ),
        paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

@override
bool shouldRepaint(CustomPainter oldDelegate) {
  return false;
}
