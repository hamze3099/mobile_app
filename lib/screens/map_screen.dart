import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../services/app_state.dart';
import 'destination_detail_screen.dart';

class MapScreen extends StatefulWidget {
  final AppState appState;

  const MapScreen({super.key, required this.appState});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Destination? _selectedDestination;
  String _filterCategory = 'All';
  bool _showListView = false;

  final List<String> _mapCategories = [
    'All',
    'Historical',
    'Beaches',
    'Nature',
    'Urban',
    'Adventure',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.appState.destinations.isNotEmpty) {
      _selectedDestination = widget.appState.destinations.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final filteredDestinations = widget.appState.destinations.where((d) {
      if (_filterCategory == 'All') return true;
      return d.category.toLowerCase() == _filterCategory.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Destinations Map'),
        actions: [
          IconButton(
            icon: Icon(_showListView ? Icons.map_outlined : Icons.list_alt_outlined),
            tooltip: _showListView ? 'Show Map Canvas' : 'Show Destinations List',
            onPressed: () {
              setState(() {
                _showListView = !_showListView;
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // MAP CANVAS OR LIST VIEW
          if (_showListView)
            ListView.builder(
              padding: const EdgeInsets.only(top: 60, bottom: 20, left: 16, right: 16),
              itemCount: filteredDestinations.length,
              itemBuilder: (context, index) {
                final dest = filteredDestinations[index];
                final isSelected = _selectedDestination?.id == dest.id;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.primary.withAlpha(25)
                        : theme.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? theme.colorScheme.primary : Colors.grey.withAlpha(40),
                      width: isSelected ? 1.8 : 1.0,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        dest.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, e, s) => Container(
                          width: 60,
                          height: 60,
                          color: Colors.blueGrey,
                          child: const Icon(Icons.place, color: Colors.white),
                        ),
                      ),
                    ),
                    title: Text(
                      dest.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${dest.country} • Lat: ${dest.latitude.toStringAsFixed(2)}, Lon: ${dest.longitude.toStringAsFixed(2)}'),
                        const SizedBox(height: 2),
                        Text(
                          '\$${dest.pricePerDay.toInt()}/day • ${dest.category}',
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      setState(() {
                        _selectedDestination = dest;
                        _showListView = false;
                      });
                    },
                  ),
                );
              },
            )
          else
            // Custom Visual Interactive Map
            InteractiveViewer(
              boundaryMargin: const EdgeInsets.all(120),
              minScale: 0.8,
              maxScale: 2.5,
              child: SizedBox(
                width: 800,
                height: 700,
                child: CustomPaint(
                  painter: _MapCanvasPainter(isDark: isDark),
                  child: Stack(
                    children: [
                      // Render Interactive Pins for each destination
                      ...filteredDestinations.map((dest) {
                        // Project latitude (-90..90) & longitude (-180..180) to canvas space
                        // X = (lon + 180) / 360 * 750 + 25
                        // Y = (90 - lat) / 180 * 550 + 75
                        final double x = ((dest.longitude + 180) / 360) * 700 + 40;
                        final double y = ((90 - dest.latitude) / 180) * 520 + 80;
                        final isSelected = _selectedDestination?.id == dest.id;

                        return Positioned(
                          left: x - (isSelected ? 26 : 20),
                          top: y - (isSelected ? 52 : 40),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDestination = dest;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Pin Bubble
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: isSelected ? 10 : 7,
                                      vertical: isSelected ? 5 : 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? theme.colorScheme.primary
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withAlpha(isSelected ? 90 : 50),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: isSelected ? Colors.white : theme.colorScheme.primary,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _getCategoryIcon(dest.category),
                                          size: isSelected ? 15 : 12,
                                          color: isSelected ? Colors.white : theme.colorScheme.primary,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          dest.name,
                                          style: TextStyle(
                                            color: isSelected ? Colors.white : Colors.black87,
                                            fontWeight: FontWeight.bold,
                                            fontSize: isSelected ? 12 : 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Pin stem
                                  Icon(
                                    Icons.arrow_drop_down,
                                    size: isSelected ? 24 : 18,
                                    color: isSelected
                                        ? theme.colorScheme.primary
                                        : Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

          // Category Filter Bar on Top of Map
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _mapCategories.length,
                itemBuilder: (context, idx) {
                  final cat = _mapCategories[idx];
                  final isSelected = _filterCategory == cat;
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(cat),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: theme.colorScheme.primary,
                      backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                      elevation: 2,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                      onSelected: (val) {
                        setState(() {
                          _filterCategory = cat;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          // Bottom Selected Destination Detail Preview Card
          if (!_showListView && _selectedDestination != null)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          _selectedDestination!.imageUrl,
                          width: 85,
                          height: 85,
                          fit: BoxFit.cover,
                          errorBuilder: (context, e, s) => Container(
                            width: 85,
                            height: 85,
                            color: Colors.blueGrey,
                            child: const Icon(Icons.place, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    _selectedDestination!.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 14),
                                    const SizedBox(width: 2),
                                    Text(
                                      _selectedDestination!.rating.toStringAsFixed(1),
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Text(
                              '${_selectedDestination!.country} • ${_selectedDestination!.category}',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$${_selectedDestination!.pricePerDay.toInt()}/day',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                    fontSize: 13,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DestinationDetailScreen(
                                          destination: _selectedDestination!,
                                          appState: widget.appState,
                                        ),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                  ),
                                  child: const Text('View Details'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'beaches':
        return Icons.beach_access;
      case 'historical':
        return Icons.account_balance;
      case 'nature':
        return Icons.forest;
      case 'urban':
        return Icons.location_city;
      case 'adventure':
        return Icons.terrain;
      default:
        return Icons.place;
    }
  }
}

// Custom Painter to render a beautiful topographic / stylized vector map surface
class _MapCanvasPainter extends CustomPainter {
  final bool isDark;

  _MapCanvasPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    // Ocean Background
    final oceanPaint = Paint()
      ..color = isDark ? const Color(0xFF0F1E36) : const Color(0xFFE0F2FE);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), oceanPaint);

    // Subtle grid lines (Latitude / Longitude)
    final gridPaint = Paint()
      ..color = (isDark ? Colors.white : Colors.blueGrey).withAlpha(18)
      ..strokeWidth = 1.0;

    for (double x = 0; x < size.width; x += 60) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 60) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Stylized Continents / Island masses
    final landPaint = Paint()
      ..color = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)
      ..style = PaintingStyle.fill;

    final landBorderPaint = Paint()
      ..color = isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // North America mass
    final pathNA = Path()
      ..moveTo(80, 100)
      ..quadraticBezierTo(220, 80, 240, 140)
      ..quadraticBezierTo(260, 240, 180, 290)
      ..quadraticBezierTo(140, 310, 120, 230)
      ..close();
    canvas.drawPath(pathNA, landPaint);
    canvas.drawPath(pathNA, landBorderPaint);

    // South America mass
    final pathSA = Path()
      ..moveTo(190, 320)
      ..quadraticBezierTo(260, 340, 250, 440)
      ..quadraticBezierTo(220, 560, 190, 580)
      ..quadraticBezierTo(170, 480, 180, 370)
      ..close();
    canvas.drawPath(pathSA, landPaint);
    canvas.drawPath(pathSA, landBorderPaint);

    // Europe & Asia (Eurasia)
    final pathEurasia = Path()
      ..moveTo(370, 90)
      ..quadraticBezierTo(560, 70, 720, 110)
      ..quadraticBezierTo(740, 240, 680, 300)
      ..quadraticBezierTo(560, 310, 480, 250)
      ..quadraticBezierTo(400, 230, 370, 160)
      ..close();
    canvas.drawPath(pathEurasia, landPaint);
    canvas.drawPath(pathEurasia, landBorderPaint);

    // Africa
    final pathAfrica = Path()
      ..moveTo(390, 220)
      ..quadraticBezierTo(480, 230, 490, 350)
      ..quadraticBezierTo(460, 490, 420, 520)
      ..quadraticBezierTo(370, 410, 380, 300)
      ..close();
    canvas.drawPath(pathAfrica, landPaint);
    canvas.drawPath(pathAfrica, landBorderPaint);

    // Australia / Oceania
    final pathOceania = Path()
      ..moveTo(630, 410)
      ..quadraticBezierTo(710, 400, 720, 480)
      ..quadraticBezierTo(680, 530, 620, 500)
      ..close();
    canvas.drawPath(pathOceania, landPaint);
    canvas.drawPath(pathOceania, landBorderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

