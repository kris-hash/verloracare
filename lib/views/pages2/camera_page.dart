import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:google_fonts/google_fonts.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  List<CameraDescription> cameras = [];
  CameraController? cameraController;
  int _currentCameraIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setupCameraController();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    cameraController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (cameraController == null ||
        cameraController?.value.isInitialized == false) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _setupCameraController();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.black, body: _buildUI());
  }

  Widget _buildUI() {
    if (cameraController == null ||
        cameraController?.value.isInitialized == false) {
      return const Center(child: CircularProgressIndicator());
    }
    return SafeArea(
      child: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close),
                  color: Colors.white,
                  iconSize: 25,
                ),
                SizedBox(width: 85),
                Text(
                  'Take pictures of\nthe affected area.',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.70,
              width: MediaQuery.sizeOf(context).width * 1,
              child: CameraPreview(cameraController!),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 110),
                IconButton(
                  onPressed: () async {
                    if (cameraController == null ||
                        !cameraController!.value.isInitialized) {
                      return;
                    }

                    try {
                      XFile picture = await cameraController!.takePicture();
                      await Gal.putImage(picture.path);
                    } catch (e) {
                      print("Error taking or saving picture: $e");
                    }
                  },
                  icon: Image(
                    image: AssetImage('images/Group 28.png'),
                    width: 90,
                    height: 90,
                  ),
                ),
                const SizedBox(width: 70),
                IconButton(
                  onPressed: _onSwitchCamera,
                  icon: const Icon(Icons.cached),
                  color: Colors.white,
                  iconSize: 30,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _setupCameraController() async {
    List<CameraDescription> available = await availableCameras();
    if (available.isNotEmpty) {
      setState(() {
        cameras = available;
        cameraController = CameraController(
          cameras[_currentCameraIndex],
          ResolutionPreset.high,
        );
      });
      cameraController
          ?.initialize()
          .then((_) {
            if (!mounted) {
              return;
            }
            setState(() {});
          })
          .catchError((Object e) {
            print(e);
          });
    }
  }

  void _onSwitchCamera() async {
    if (cameras.length < 2) return;

    if (cameraController != null) {
      await cameraController!.dispose();
    }

    setState(() {
      _currentCameraIndex = (_currentCameraIndex + 1) % cameras.length;
    });

    _setupCameraController();
  }
}
