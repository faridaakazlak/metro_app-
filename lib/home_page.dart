
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:metro_app/second_page.dart';
import 'package:url_launcher/url_launcher.dart';


class LatLng{
  final double latitude;
  final double longitude;

  LatLng(this.latitude, this.longitude);
}


class HomePage extends StatelessWidget {
  HomePage({super.key});

  
  final line1 = [
    'Helwan',
    'Ain Helwan',
    'Helwan University',
    'Wadi Hof',
    'Hadayeq Helwan',
    'Elmasraa',
    'Tura El-Asmant',
    'Kozzika',
    'Tora El-Balad',
    'Sakanat El-Maadi',
    'Maadi',
    'Hadayeq El-Maadi',
    'Dar El-Salam',
    'El-Zahraa',
    'Mar Girgis',
    'El-Malek El-Saleh',
    'Al-Sayeda Zeinab',
    'Saad Zaghloul',
    'Sadat',
    'Nasser',
    'Orabi',
    'Al Shohadaa',
    'Ghamra',
    'El-Demerdash',
    'Manshiet El-Sadr',
    'Kobri El-Qobba',
    'Hammamet El-Qobba',
    'Saray El-Qobba',
    'Hadayeq El-Zaitoun',
    'Helmeyet El-Zaitoun',
    'El-matareyya',
    'Ain Shams',
    'Ezbet El-Nakhl',
    'El-Marg',
    'New Marg'
  ];

  
  final line2 = [
    'Shubra Al Khaimah',
    'Koliet El-Zeraa',
    'Mezallat',
    'Khalafawy',
    'St. Teresa',
    'Rod El-Farag',
    'Masarra',
    'Al Shohadaa',
    'Attaba',
    'Mohamed Naguib',
    'Sadat',
    'Opera',
    'Dokki',
    'El Bohoth',
    'Cairo University',
    'Faisal',
    'Giza',
    'Omm El-Masreyen',
    'Sakiat Mekky',
    'El Monib'
  ];

  
  final line3a = [
    'Adly Mansour',
    'Haykestep',
    'Omar Ibn El Khattab',
    'Qubaa',
    'Hesham Barakat',
    'El Nozha',
    'El Shams Club',
    'Alf Maskan',
    'Heliopolis',
    'Haroun',
    'Al Ahram',
    'Koleyet El-Banat',
    'Stadium',
    'Fair Zone',
    'Abbasiya',
    'Abdou Pasha',
    'El-Geish',
    'Bab El Shaariya',
    'Attaba',
    'Nasser',
    'Maspero',
    'Safaa Hijazy',
    'Kit Kat',
    'Tawfikia',
    'Wadi El Nile',
    'Gamet El Dowal',
    'Boulak El Dakrour',
    'Cairo University'
  ];

 
  final line3b = [
    'Adly Mansour',
    'Haykestep',
    'Omar Ibn El Khattab',
    'Qubaa',
    'Hesham Barakat',
    'El Nozha',
    'El Shams Club',
    'Alf Maskan',
    'Heliopolis',
    'Haroun',
    'Al Ahram',
    'Koleyet El-Banat',
    'Stadium',
    'Fair Zone',
    'Abbasiya',
    'Abdou Pasha',
    'El-Geish',
    'Bab El Shaariya',
    'Attaba',
    'Nasser',
    'Maspero',
    'Safaa Hijazy',
    'Kit Kat',
    'Sudan',
    'Imbaba',
    'El-Bohy',
    'El-Qawmia',
    'Ring Road',
    'Rod El Farag Corridor'
  ];


final Map<String, LatLng> stationCoordinates = {
    // Line 1 coordinates
    'Helwan': LatLng(29.84899477015505, 31.33423558960601),
    'Ain Helwan': LatLng(29.862615818947397, 31.32489147119226),
    'Helwan University': LatLng(29.86953045594735, 31.320088353412693),
    'Wadi Hof': LatLng(29.87908794495804, 31.313574402488133),
    'Hadayeq Helwan': LatLng(29.89726605761972, 31.304143488697015),
    'Elmasraa': LatLng(30.07090620060927, 31.245100425197425),
    'Tura El-Esmant': LatLng(29.925975498460737, 31.28756262378443),
    'Kozzika': LatLng(29.936275245438825, 31.281821936848516),
    'Tora El-Balad': LatLng(29.946775082603015, 31.27298358441129),
    'Sakanat El-Maadi': LatLng(29.95319544914499, 31.262999145105777),
    'Maadi': LatLng(29.960225382930737, 31.257737810962965),
    'Hadayeq El-Maadi': LatLng(29.97015309607106, 31.25060779001444),
    'Dar El-Salam': LatLng(29.98207413148235, 31.24217529996236),
    'El-Zahraa': LatLng(29.995467737146274, 31.23112918653804),
    'Mar Girgis': LatLng(30.00615703823539, 31.22940849772135),
    'El-Malek El-Saleh': LatLng(30.017726930935893, 31.231056760970663),
    'Al-Sayeda Zeinab': LatLng(30.02930035094021, 31.235426776405575),
    'Saad Zaghloul': LatLng(30.037041984895925, 31.23839723010632),
    'Sadat': LatLng(30.044147196313506, 31.234423563755367),
    'Nasser': LatLng(30.053515090449782, 31.238735027704628),
    'Orabi': LatLng(30.056703143514163, 31.242055076939028),
    'Al Shohadaa': LatLng(30.0610836116157, 31.24605126278563),
    'Ghamra': LatLng(30.069038259885566, 31.26461545464521),
    'El-Demerdash': LatLng(30.07719572605938, 31.277841103163993),
    'Manshiet El-Sadr': LatLng(30.08199735983747, 31.28753717795901),
    'Kobri El-Qobba': LatLng(30.087210899805658, 31.29410141354151),
    'Hammamet El-Qobba': LatLng(30.09125090451532, 31.29890985889553),
    'Saray El-Qobba': LatLng(30.097657394450493, 31.304561216537127),
    'Hadayeq El-Zaitoun': LatLng(30.105899855812794, 31.310483025135976),
    'Helmeyet El-Zaitoun': LatLng(30.113874581728094, 31.31413475343689),
    'El-matareyya': LatLng(30.12134729495949, 31.313721625199587),
    'Ain Shams': LatLng(30.131039288624876, 31.319089723311013),
    'Ezbet El-Nakhl': LatLng(30.13933307578462, 31.324423540823993),
    'El-Marg': LatLng(30.163628053397318, 31.338372558594394),
    'New Marg': LatLng(30.16366167920537, 31.338366523624302),

    // Line 2 coordinates
    'Shubra Al Khaimah': LatLng(30.12244677993436, 31.24453991164728),
    'Koliet El-Zeraa': LatLng(30.113704635962595, 31.248669895751625),
    'Mezallat': LatLng(30.10418645709209, 31.245639384094225),
    'Khalafawy': LatLng(30.097239501891313, 31.245497406211275),
    'St. Teresa': LatLng(30.08796557789982, 31.24549135464613),
    'Rod El-Farag': LatLng(30.08059967976732, 31.245405554645682),
    'Masarra': LatLng(30.07194956232686, 31.245017535764475),
    'Al Shohadaa': LatLng(30.052359494153574, 31.246802171093247),
    'Attaba': LatLng(30.045332603470488, 31.24416095464419),
    'Mohamed Naguib': LatLng(30.04196163620603, 31.224979363648348),
    'Sadat': LatLng(30.038452270783875, 31.212225217640515),
    'Opera': LatLng(30.035794687571677, 31.200167269061744),
    'Dokki': LatLng(30.026021694637727, 31.20115979999058),
    'El Bohoth': LatLng(30.017056806881914, 31.203973471210002),
    'Cairo University': LatLng(30.01090106091377, 31.20575061234878),
    'Faisal': LatLng(30.005666649950477, 31.208121536851504),
    'Giza': LatLng(29.99550771274667, 31.20865532519437),
    'Omm El-Masreyen': LatLng(29.981105282416344, 31.21232596193067),
    'Sakiat Mekky': LatLng(30.146471299406727, 31.42132092185433),
    'El Monib': LatLng(30.143868187887335, 31.404696943005774),

    // Line 3a coordinates
    'Adly Mansour': LatLng(30.140395936976844, 31.394343929447768),
    'Haykestep': LatLng(30.13484147299483, 31.38374432520022),
    'Omar Ibn El Khattab': LatLng(30.130840313688054, 31.37293733685674),
    'Qubaa': LatLng(30.128001132875657, 31.36017296256866),
    'Hesham Barakat': LatLng(30.12549666040891, 31.348878772751675),
    'El Nozha': LatLng(30.119025155254956, 31.34019034851298),
    'El Shams Club': LatLng(30.108437797199, 31.33830700742533),
    'Alf Maskan': LatLng(30.101383939051296, 31.332969400733543),
    'Heliopolis': LatLng(30.091730479344687, 31.32631837795957),
    'Haroun': LatLng(30.083455685322193, 31.328841382855646),
    'Al Ahram': LatLng(30.073179146970343, 31.31727499511183),
    'Koleyet El-Banat': LatLng(30.073267420058812, 31.30097932519763),
    'Stadium': LatLng(30.071999482248422, 31.283372313540873),
    'Fair Zone': LatLng(30.064796643979523, 31.274750666301816),
    'Abbasiya': LatLng(30.061770916406264, 31.266879315689607),
    'Abdou Pasha': LatLng(30.054156918602878, 31.25587595396264),
    'El-Geish': LatLng(30.05562073492909, 31.23208848470186),
    'Bab El Shaariya': LatLng(30.06245430227317, 31.222603205215325),
    'Attaba': LatLng(30.066514914402696, 31.212989439914338),
    'Nasser': LatLng(30.065263281573905, 31.202187784092803),
    'Maspero': LatLng(30.058395603875944, 31.201038454644713),
    'Safaa Hijazy': LatLng(30.050182744192337, 31.198935936853378),
    'Kit Kat': LatLng(30.037573101861422, 31.195604666300504),
    'Tawfikia': LatLng(30.06997227476265, 31.204473776407617),
    'Wadi El Nile': LatLng(30.075841426504166, 31.20747078804217),
    'Gamet El Dowal': LatLng(30.08436747932331, 31.211303725198125),
    'Boulak El Dakrour': LatLng(30.093134063041177, 31.209138045451706),
    'Cairo University': LatLng(30.09643040151881, 31.19958276362098),

    // Line 3b coordinates (shared stations with 3a have same coordinates)
    'Sudan': LatLng(30.101919602359846, 31.18442432703878),
    'Imbaba': LatLng(30.101919602359846, 31.18442432703878),
    'El-Bohy': LatLng(30.101919602359846, 31.18442432703878),
    'El-Qawmia': LatLng(30.101919602359846, 31.18442432703878),
    'Ring Road': LatLng(30.101919602359846, 31.18442432703878),
    'Rod El Farag Corridor': LatLng(30.101919602359846, 31.18442432703878),
  };

  var numOfStations = ''.obs;
  var time = ''.obs;
  var price = ''.obs;
  var showMoreButton = false.obs;
  final isButtonEnabled = false.obs;
  

  final startController = TextEditingController();
  final endController = TextEditingController();
  final placeController = TextEditingController();

  List<String> route = [];
  String best = '';

  List<String> get allStations =>
      [...line1, ...line2, ...line3a, ...line3b].toSet().toList();

  String getLineName(String station) {
    if (line1.contains(station)) return 'line1';
    if (line2.contains(station)) return 'line2';
    if (line3a.contains(station)) return 'line3a';
    return 'line3b';
  }

  List<String> getLine(String station) {
    if (line1.contains(station)) return line1;
    if (line2.contains(station)) return line2;
    if (line3a.contains(station)) return line3a;
    return line3b;
  }

  List<String> getPath(List<String> line, int from, int to) {
    return from < to
        ? line.sublist(from, to + 1)
        : line.sublist(to, from + 1).reversed.toList();
  }

  int calculatePrice(int count) {
    if (count < 10) return 8;
    if (count < 17) return 10;
    if (count < 24) return 15;
    return 20;
  }

  int calculateTime(int count) => count * 2;

  // Function to find nearest station to a given place
  Future<void> findNearestStation() async {
    try {
      final placeName = placeController.text.trim();
      if (placeName.isEmpty) {
        Get.snackbar('Error', 'Please enter a place name');
        return;
      }

      // Show loading indicator
      Get.snackbar('Searching', 'Finding nearest station...', 
          showProgressIndicator: true, isDismissible: false);

      // Get coordinates from place name
      List<Location> locations = await locationFromAddress(placeName);
      
      if (locations.isEmpty) {
        Get.closeCurrentSnackbar();
        Get.snackbar('Error', 'Place not found. Please try another name');
        return;
      }

      final placeLocation = locations.first;
      double minDistance = double.infinity;
      String nearestStation = '';

      // Calculate distance to all stations
      for (String stationName in stationCoordinates.keys) {
        LatLng stationCoords = stationCoordinates[stationName]!;
        
        double distance = Geolocator.distanceBetween(
          placeLocation.latitude,
          placeLocation.longitude,
          stationCoords.latitude,
          stationCoords.longitude,
        );

        if (distance < minDistance) {
          minDistance = distance;
          nearestStation = stationName;
        }
      }

      // Set the nearest station in the end controller
      endController.text = nearestStation;
      
      // Update button state
      isButtonEnabled.value = startController.text.isNotEmpty && 
                              endController.text.isNotEmpty;

      Get.closeCurrentSnackbar();
      Get.snackbar('Success', 
          'Nearest station found: $nearestStation\n'
          'Distance: ${(minDistance / 1000).toStringAsFixed(2)} km');

    } catch (e) {
      Get.closeCurrentSnackbar();
      Get.snackbar('Error', 'Failed to find location: ${e.toString()}');
    }
  }

  // Function to find nearest station to current location
  Future<void> findNearestStationToCurrentLocation() async {
    try {
      // Check location permissions first
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Error', 'Location services are disabled.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar('Error', 'Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar('Error', 
            'Location permissions are permanently denied, we cannot request permissions.');
        return;
      }

      // Show loading indicator
      Get.snackbar('Getting Location', 'Finding your nearest station...', 
          showProgressIndicator: true, isDismissible: false);

      // Get current position
      Position currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double minDistance = double.infinity;
      String nearestStation = '';

      // Calculate distance to all stations
      for (String stationName in stationCoordinates.keys) {
        LatLng stationCoords = stationCoordinates[stationName]!;
        
        double distance = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          stationCoords.latitude,
          stationCoords.longitude,
        );

        if (distance < minDistance) {
          minDistance = distance;
          nearestStation = stationName;
        }
      }

      // Set the nearest station in the start controller
      startController.text = nearestStation;
      
      // Update button state
      isButtonEnabled.value = startController.text.isNotEmpty && 
                              endController.text.isNotEmpty;

      Get.closeCurrentSnackbar();
      Get.snackbar('Success', 
          'Nearest station to your location: $nearestStation\n'
          'Distance: ${(minDistance / 1000).toStringAsFixed(2)} km');

    } catch (e) {
      Get.closeCurrentSnackbar();
      Get.snackbar('Error', 'Failed to get your location: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Metro app',),
      centerTitle: true,
      backgroundColor: Color.fromARGB(255, 155, 126, 189),     
 ),
 
      body: SingleChildScrollView(
        child: Column(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownMenu<String>(
                        onSelected: (value) {
                          startController.text = value ?? '';
                          isButtonEnabled.value =
                              startController.text.isNotEmpty &&
                                  endController.text.isNotEmpty;
                        },
                        menuHeight: 200,
                        controller: startController,
                        width: double.infinity,
                        enableFilter: true,
                        enableSearch: true,
                        requestFocusOnTap: true,
                        hintText: 'please select start station',
                        dropdownMenuEntries: [
                          for (var station in allStations)
                            DropdownMenuEntry(value: station, label: station)
                        ],
                      ),
                    ),
                    IconButton(
                      color: Color.fromARGB(255, 155, 126, 189),
                      iconSize: 30,
                      onPressed: () async {
                        await getLocation();
                        
                        // Check if start controller has text
                        if (startController.text.isNotEmpty) {
                          // Format the station name by replacing spaces with plus signs
                          String formattedStationName = startController.text.replaceAll(' ', '+');
                          
                          final url = Uri.parse('geo:0,0?q=$formattedStationName+egypt');
                          await launchUrl(url);
                        } else {
                          Get.snackbar('Error', 'Please select a start station first');
                        }
                      },
                      icon: Icon(Icons.location_on),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownMenu<String>(
                onSelected: (value) {
                  endController.text = value ?? '';
                  isButtonEnabled.value = startController.text.isNotEmpty &&
                      endController.text.isNotEmpty;
                },
                menuHeight: 200,
                controller: endController,
                width: double.infinity,
                enableFilter: true,
                enableSearch: true,
                requestFocusOnTap: true,
                hintText: 'please select end station',
                
                dropdownMenuEntries: [
                  for (var station in allStations)
                    DropdownMenuEntry(value: station, label: station)
                ],
              ),
            ),
            Obx(() => ElevatedButton(
                  onPressed: isButtonEnabled.value
                      ? () {
                          if (startController.text.isEmpty ||
                              endController.text.isEmpty) {
                            Get.snackbar(
                                'Error', 'Please select both stations');
                            return;
                          }

                          if (startController.text == endController.text) {
                            Get.snackbar(
                                'Error', 'You are already in your destination');
                            showMoreButton.value = false;
                            return;
                          }

                          List<String> startLine =
                              getLine(startController.text);
                          List<String> arrivalLine =
                              getLine(endController.text);
                          final startLineName =
                              getLineName(startController.text);
                          final arrivalLineName =
                              getLineName(endController.text);

                         
                          if (startLineName == arrivalLineName) {
                            best = '';
                            final indexOfStart =
                                startLine.indexOf(startController.text);
                            final indexOfArrival =
                                arrivalLine.indexOf(endController.text);
                            route = getPath(
                                startLine, indexOfStart, indexOfArrival);
                          }
                         
                          else {
                            final commonStations = startLine
                                .toSet()
                                .intersection(arrivalLine.toSet())
                                .toList();
                            if (commonStations.isEmpty) {
                              Get.snackbar(
                                  'Error', 'No connection between these lines');
                              return;
                            }

                            best = commonStations[0];
                            var minStations =
                                (startLine.indexOf(startController.text) -
                                            startLine.indexOf(best))
                                        .abs() +
                                    (arrivalLine.indexOf(endController.text) -
                                            arrivalLine.indexOf(best))
                                        .abs();

                            for (int i = 1; i < commonStations.length; i++) {
                              int stations = (startLine
                                              .indexOf(startController.text) -
                                          startLine.indexOf(commonStations[i]))
                                      .abs() +
                                  (arrivalLine.indexOf(endController.text) -
                                          arrivalLine
                                              .indexOf(commonStations[i]))
                                      .abs();
                              if (stations < minStations) {
                                minStations = stations;
                                best = commonStations[i];
                              }
                            }

                            int indexStart =
                                startLine.indexOf(startController.text);
                            int indexTransfer1 = startLine.indexOf(best);
                            List<String> part1 =
                                getPath(startLine, indexStart, indexTransfer1);

                            int indexArrival =
                                arrivalLine.indexOf(endController.text);
                            int indexTransfer2 = arrivalLine.indexOf(best);
                            List<String> part2 = getPath(
                                arrivalLine, indexTransfer2, indexArrival);

                            route = part1 + part2.sublist(1);
                          }

                          numOfStations.value = '${route.length - 1} stations';
                          time.value =
                              '${calculateTime(route.length - 1)} minutes';
                          price.value =
                              '${calculatePrice(route.length - 1)} LE';
                          showMoreButton.value = true;
                        }
                      : null,
                  child: Text('Show'),
                )),
            SizedBox(height: 8),
            Obx(() {
              if (showMoreButton.value) {
                return Column(
                  children: [
                    Text(numOfStations.value),
                    Text(time.value),
                    Text(price.value),
                  ],
                );
              } else {
                return SizedBox.shrink();
              }
            }),
            Obx(() {
              if (showMoreButton.value) {
                return ElevatedButton(
                  onPressed: () {
                    Get.to(SecondPage(), arguments: [route, best, ]);
                  },
                  child: Text('More Details'),
                );
              } else {
                return SizedBox.shrink();
              }
            }),
            ElevatedButton(
              onPressed: findNearestStationToCurrentLocation,
              child: Text('Nearest Station'),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: placeController,
                      decoration: InputDecoration(
                          hintText: 'Enter place you want to go',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          ),
                          border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ElevatedButton(
                      onPressed: findNearestStation,
                      child: Text('Search'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> getLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled =
      await Geolocator.isLocationServiceEnabled(); 
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    Get.snackbar('Error', 'Location services are disabled.');
    return;
  }
  permission = await Geolocator.checkPermission(); 
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission(); 
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      Get.snackbar('Error', 'Location permissions are denied');
      return;
    }
  }
  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    Get.snackbar('Error',
        'Location permissions are permanently denied, we cannot request permissions.'); 
    return;
  }
}