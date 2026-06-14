import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../providers/sar_case_provider.dart';

class ActiveCaseMapScreen extends StatefulWidget {
  const ActiveCaseMapScreen({Key? key}) : super(key: key);

  @override
  State<ActiveCaseMapScreen> createState() => _ActiveCaseMapScreenState();
}

class _ActiveCaseMapScreenState extends State<ActiveCaseMapScreen> {
  late GoogleMapController mapController;
  Set<Circle> circles = {};
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateMapMarkers();
    });
  }

  void _updateMapMarkers() {
    final cases = context.read<SARCaseProvider>().cases;
    
    final newMarkers = <Marker>{};
    final newCircles = <Circle>{};

    for (var sarCase in cases) {
      newMarkers.add(
        Marker(
          markerId: MarkerId(sarCase.id),
          position: LatLng(sarCase.latitude, sarCase.longitude),
          infoWindow: InfoWindow(
            title: sarCase.reporterName,
            snippet: sarCase.lastSeenLocation,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueRed,
          ),
        ),
      );

      newCircles.add(
        Circle(
          circleId: CircleId(sarCase.id),
          center: LatLng(sarCase.latitude, sarCase.longitude),
          radius: sarCase.safeZoneRadius.toDouble(),
          strokeColor: Colors.green,
          strokeWidth: 2,
          fillColor: Colors.green.withOpacity(0.2),
        ),
      );
    }

    setState(() {
      markers = newMarkers;
      circles = newCircles;
    });

    if (newMarkers.isNotEmpty) {
      final firstMarker = newMarkers.first;
      mapController.animateCamera(
        CameraUpdate.newLatLng(
          firstMarker.position,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SARCaseProvider>(
      builder: (context, provider, _) {
        if (provider.cases.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  size: 80,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'No cases on map',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return GoogleMap(
          onMapCreated: (controller) {
            mapController = controller;
            _updateMapMarkers();
          },
          initialCameraPosition: CameraPosition(
            target: LatLng(
              provider.cases.first.latitude,
              provider.cases.first.longitude,
            ),
            zoom: 13,
          ),
          markers: markers,
          circles: circles,
          mapType: MapType.hybrid,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          zoomControlsEnabled: true,
          scrollGesturesEnabled: true,
          zoomGesturesEnabled: true,
        );
      },
    );
  }
}
