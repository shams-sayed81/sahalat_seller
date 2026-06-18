import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────
//  Data Model
// ─────────────────────────────────────────────────────────────
class ServiceZone {
  final String id;
  final String name;
  final String city;
  final double lat;
  final double lng;
  final double radiusKm;
  final double baseFeeSar;
  final double feePerKm;
  final Color color;
  final bool isActive;
  final int visitCount;

  const ServiceZone({
    required this.id,
    required this.name,
    required this.city,
    required this.lat,
    required this.lng,
    required this.radiusKm,
    required this.baseFeeSar,
    required this.feePerKm,
    required this.color,
    required this.isActive,
    required this.visitCount,
  });

  ServiceZone copyWith({
    String? name,
    String? city,
    double? lat,
    double? lng,
    double? radiusKm,
    double? baseFeeSar,
    double? feePerKm,
    Color? color,
    bool? isActive,
  }) {
    return ServiceZone(
      id: id,
      name: name ?? this.name,
      city: city ?? this.city,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      radiusKm: radiusKm ?? this.radiusKm,
      baseFeeSar: baseFeeSar ?? this.baseFeeSar,
      feePerKm: feePerKm ?? this.feePerKm,
      color: color ?? this.color,
      isActive: isActive ?? this.isActive,
      visitCount: visitCount,
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  View
// ─────────────────────────────────────────────────────────────
class ClinicLocationsView extends StatefulWidget {
  const ClinicLocationsView({super.key});

  @override
  State<ClinicLocationsView> createState() => _ClinicLocationsViewState();
}

class _ClinicLocationsViewState extends State<ClinicLocationsView> {
  static const Color brandPrimary = Color(0xFF0D9488);

  String _searchQuery = '';

  final List<ServiceZone> _zones = [
    const ServiceZone(
      id: 'z1',
      name: 'شمال الرياض',
      city: 'الرياض',
      lat: 24.7736,
      lng: 46.7386,
      radiusKm: 15,
      baseFeeSar: 150,
      feePerKm: 5,
      color: Color(0xFF3B82F6),
      isActive: true,
      visitCount: 0,
    ),
    const ServiceZone(
      id: 'z2',
      name: 'شرق الرياض',
      city: 'الرياض',
      lat: 24.7136,
      lng: 46.8186,
      radiusKm: 12,
      baseFeeSar: 150,
      feePerKm: 5,
      color: Color(0xFF10B981),
      isActive: true,
      visitCount: 0,
    ),
    const ServiceZone(
      id: 'z3',
      name: 'غرب الرياض',
      city: 'الرياض',
      lat: 24.7300,
      lng: 46.6200,
      radiusKm: 20,
      baseFeeSar: 150,
      feePerKm: 5,
      color: Color(0xFFF59E0B),
      isActive: true,
      visitCount: 0,
    ),
    const ServiceZone(
      id: 'z4',
      name: 'جنوب الرياض',
      city: 'الرياض',
      lat: 24.6200,
      lng: 46.7100,
      radiusKm: 25,
      baseFeeSar: 175,
      feePerKm: 6,
      color: Color(0xFFEF4444),
      isActive: true,
      visitCount: 0,
    ),
    const ServiceZone(
      id: 'z5',
      name: 'الخرج',
      city: 'الخرج',
      lat: 24.1500,
      lng: 47.3200,
      radiusKm: 30,
      baseFeeSar: 200,
      feePerKm: 7,
      color: Color(0xFF8B5CF6),
      isActive: true,
      visitCount: 8,
    ),
    const ServiceZone(
      id: 'z6',
      name: 'المرج',
      city: 'الرياض',
      lat: 24.5100,
      lng: 46.7800,
      radiusKm: 18,
      baseFeeSar: 160,
      feePerKm: 5,
      color: Color(0xFFEC4899),
      isActive: false,
      visitCount: 3,
    ),
  ];

  List<ServiceZone> get _filtered {
    if (_searchQuery.isEmpty) return _zones;
    return _zones
        .where((z) =>
            z.name.contains(_searchQuery) || z.city.contains(_searchQuery))
        .toList();
  }

  // ── KPI helpers ──────────────────────────────────────────────
  int get _totalZones => _zones.length;
  int get _activeZones => _zones.where((z) => z.isActive).length;
  double get _maxRadius =>
      _zones.fold(0.0, (m, z) => z.radiusKm > m ? z.radiusKm : m);
  double get _avgFee =>
      _zones.isEmpty ? 0 : _zones.map((z) => z.baseFeeSar).reduce((a, b) => a + b) / _zones.length;

  // ─────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Header ───────────────────────────────────────────
        _buildHeader(),
        // ── Body ─────────────────────────────────────────────
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search bar
                _buildSearchBar(),
                const SizedBox(height: 20),
                // KPI row
                _buildKpiRow(),
                const SizedBox(height: 20),
                // Map placeholder
                _buildMapPlaceholder(),
                const SizedBox(height: 20),
                // Zone cards grid
                _buildZonesGrid(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Header ────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'إدارة مناطق الخدمة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'تحديد وإدارة المناطق المخدومة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () => _showAddZoneDialog(context),
            icon: const Icon(Icons.add, size: 18, color: Colors.white),
            label: const Text(
              'إضافة منطقة جديدة',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  // ── Search Bar ────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return TextField(
      onChanged: (v) => setState(() => _searchQuery = v),
      style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 20),
        hintText: 'ابحث عن منطقة...',
        hintStyle: TextStyle(
            fontFamily: 'Cairo', fontSize: 13, color: Colors.grey.shade400),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: brandPrimary, width: 1.5)),
      ),
    );
  }

  // ── KPI Row ───────────────────────────────────────────────────
  Widget _buildKpiRow() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: LayoutBuilder(builder: (ctx, constraints) {
        final isWide = constraints.maxWidth > 600;
        final items = [
          _KpiItem(label: 'إجمالي المناطق', value: '$_totalZones', color: brandPrimary),
          _KpiItem(
              label: 'المناطق النشطة',
              value: '$_activeZones',
              color: Colors.green),
          _KpiItem(
              label: 'أقصى نطاق',
              value: '${_maxRadius.toInt()} كم',
              color: Colors.orange),
          _KpiItem(
              label: 'متوسط الرسوم',
              value: '${_avgFee.toStringAsFixed(2)} ريال',
              color: Colors.purple),
        ];
        if (isWide) {
          return Row(
            children: items
                .map((item) => Expanded(
                      child: _buildKpiCell(item,
                          showDivider: item != items.last),
                    ))
                .toList(),
          );
        } else {
          return Wrap(
            children: items
                .map((item) => SizedBox(
                      width: constraints.maxWidth / 2,
                      child: _buildKpiCell(item, showDivider: false),
                    ))
                .toList(),
          );
        }
      }),
    );
  }

  Widget _buildKpiCell(_KpiItem item, {required bool showDivider}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(
                left: BorderSide(color: Color(0xFFE2E8F0)))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.value,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: item.color,
            ),
          ),
        ],
      ),
    );
  }

  // ── Map Placeholder ───────────────────────────────────────────
  Widget _buildMapPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                const Icon(Icons.near_me_rounded,
                    color: brandPrimary, size: 18),
                const SizedBox(width: 8),
                const Text(
                  'خريطة المناطق المخدومة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          // map body
          Container(
            height: 280,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(12)),
            ),
            child: Stack(
              children: [
                // grid lines simulating map tiles
                CustomPaint(
                  painter: _MapGridPainter(),
                  child: const SizedBox.expand(),
                ),
                // legend
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.07),
                          blurRadius: 8,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('المناطق',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 10,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        ..._zones.take(6).map((z) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: z.color,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(z.name,
                                      style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 10,
                                          color: Colors.black87)),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
                // center pin
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_on_rounded,
                          size: 44, color: Colors.grey.shade400),
                      const SizedBox(height: 8),
                      const Text(
                        'عرض الخريطة التفاعلية',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 13,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () => ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(
                          content: Text(
                              'سيتم عرض جميع مناطق الخدمة على خريطة تفاعلية'),
                          backgroundColor: brandPrimary,
                        )),
                        child: const Text(
                          'سيتم عرض جميع مناطق الخدمة على خريطة تفاعلية',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: brandPrimary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Zones Grid ────────────────────────────────────────────────
  Widget _buildZonesGrid() {
    final filtered = _filtered;
    if (filtered.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text('لا توجد مناطق مطابقة للبحث.',
              style: TextStyle(fontFamily: 'Cairo', color: Colors.grey)),
        ),
      );
    }

    return LayoutBuilder(builder: (ctx, constraints) {
      final isWide = constraints.maxWidth > 700;
      if (!isWide) {
        return Column(
          children: filtered.map((z) => _buildZoneCard(z)).toList(),
        );
      }
      // 2-column grid
      final rows = <Widget>[];
      for (int i = 0; i < filtered.length; i += 2) {
        final a = filtered[i];
        final b = i + 1 < filtered.length ? filtered[i + 1] : null;
        rows.add(
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildZoneCard(a)),
              const SizedBox(width: 16),
              Expanded(child: b != null ? _buildZoneCard(b) : const SizedBox()),
            ],
          ),
        );
      }
      return Column(children: rows);
    });
  }

  // ── Zone Card ─────────────────────────────────────────────────
  Widget _buildZoneCard(ServiceZone zone) {
    final fee10 = (zone.baseFeeSar + 10 * zone.feePerKm);
    final fee25 = (zone.baseFeeSar + 25 * zone.feePerKm);
    final fee50 = (zone.baseFeeSar + 50 * zone.feePerKm);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── card header ──
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // color dot
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: zone.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // name + city
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        zone.name,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      Text(
                        zone.city,
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                ),
                // active badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: zone.isActive
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.grey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: zone.isActive
                          ? Colors.green.withValues(alpha: 0.3)
                          : Colors.grey.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    zone.isActive ? 'نشطة' : 'غير نشطة',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: zone.isActive ? Colors.green : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── coordinates ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _coordChip('Lat:', zone.lat.toStringAsFixed(4),
                    Colors.orange),
                const SizedBox(width: 10),
                _coordChip('Lng:', zone.lng.toStringAsFixed(4),
                    Colors.purple),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ── stats row ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _statCell('عدد الزيارات', '${zone.visitCount}',
                    Icons.calendar_month_outlined),
                const SizedBox(width: 20),
                _statCell('نطاق الخدمة',
                    '${zone.radiusKm.toInt()} كم',
                    Icons.near_me_rounded),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── pricing section ──
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _pricingKv(
                          'رسوم أساسية', '${zone.baseFeeSar.toInt()} ريال'),
                    ),
                    Expanded(
                      child: _pricingKv('رسوم الكيلومتر',
                          '${zone.feePerKm.toInt()} ريال/كم'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'أمثلة على التكلفة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                        child: _distanceFeeChip('10 كم', fee10)),
                    const SizedBox(width: 8),
                    Expanded(
                        child: _distanceFeeChip('25 كم', fee25)),
                    const SizedBox(width: 8),
                    Expanded(
                        child: _distanceFeeChip('50 كم', fee50)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── action buttons ──
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(
                    content: Text('عرض ${zone.name} على الخريطة'),
                    backgroundColor: brandPrimary,
                  )),
                  icon: const Icon(Icons.map_outlined,
                      size: 14, color: brandPrimary),
                  label: const Text('عرض على الخريطة',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: brandPrimary,
                          fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                        color: brandPrimary, width: 0.8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7)),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () =>
                      _showEditZoneDialog(context, zone),
                  icon: Icon(Icons.edit_outlined,
                      size: 14, color: Colors.grey.shade600),
                  label: Text('تعديل',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: Colors.grey.shade300, width: 0.8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── small helpers ─────────────────────────────────────────────

  Widget _coordChip(String label, String value, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,
            style: TextStyle(
                fontFamily: 'Cairo', fontSize: 11, color: color,
                fontWeight: FontWeight.bold)),
        const SizedBox(width: 3),
        Text(value,
            style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: Color(0xFF0F172A))),
      ],
    );
  }

  Widget _statCell(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 10,
                color: Colors.grey.shade400)),
        const SizedBox(height: 2),
        Row(
          children: [
            Text(value,
                style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF0F172A))),
            const SizedBox(width: 4),
            Icon(icon, size: 14, color: Colors.grey.shade400),
          ],
        ),
      ],
    );
  }

  Widget _pricingKv(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 10,
                color: Colors.grey.shade500)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Color(0xFF0F172A))),
      ],
    );
  }

  Widget _distanceFeeChip(String dist, double fee) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Text(dist,
              style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 10,
                  color: Colors.grey.shade500)),
          const SizedBox(height: 2),
          Text('${fee.toStringAsFixed(2)} ريال',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  color: Color(0xFF0F172A))),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  //  Add Zone Dialog
  // ─────────────────────────────────────────────────────────────
  void _showAddZoneDialog(BuildContext context) {
    _showZoneDialog(context, null);
  }

  void _showEditZoneDialog(BuildContext context, ServiceZone zone) {
    _showZoneDialog(context, zone);
  }

  void _showZoneDialog(BuildContext context, ServiceZone? existing) {
    final nameCtrl =
        TextEditingController(text: existing?.name ?? '');
    final cityCtrl =
        TextEditingController(text: existing?.city ?? 'الرياض');
    final latCtrl = TextEditingController(
        text: existing != null
            ? existing.lat.toStringAsFixed(4)
            : '24.7136');
    final lngCtrl = TextEditingController(
        text: existing != null
            ? existing.lng.toStringAsFixed(4)
            : '46.6753');
    final radiusCtrl = TextEditingController(
        text: existing != null
            ? existing.radiusKm.toInt().toString()
            : '15');
    final baseFeeCtrl = TextEditingController(
        text: existing != null
            ? existing.baseFeeSar.toInt().toString()
            : '150');
    final perKmCtrl = TextEditingController(
        text: existing != null
            ? existing.feePerKm.toInt().toString()
            : '5');
    Color selectedColor =
        existing?.color ?? const Color(0xFF3B82F6);
    bool isActive = existing?.isActive ?? true;

    final colorOptions = [
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEF4444),
      const Color(0xFF8B5CF6),
      const Color(0xFFEC4899),
    ];

    showDialog(
      context: context,
      builder: (dialCtx) {
        return StatefulBuilder(
          builder: (innerCtx, setDs) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: Dialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: SizedBox(
                  width: 480,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ── dialog header ──
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16),
                          decoration: const BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: Color(0xFFE2E8F0))),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  existing == null
                                      ? 'إضافة منطقة خدمة جديدة'
                                      : 'تعديل ${existing.name}',
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close,
                                    size: 18, color: Colors.grey),
                                onPressed: () =>
                                    Navigator.pop(dialCtx),
                              ),
                            ],
                          ),
                        ),

                        // ── form fields ──
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.stretch,
                            children: [
                              // name + city
                              Row(children: [
                                Expanded(
                                    child: _dField(nameCtrl,
                                        'اسم المنطقة',
                                        hint: 'مثال: شمال الرياض')),
                                const SizedBox(width: 12),
                                Expanded(
                                    child: _dField(cityCtrl,
                                        'المدينة/المنطقة',
                                        hint: 'مثال: الرياض')),
                              ]),
                              const SizedBox(height: 14),
                              // lat + lng
                              Row(children: [
                                Expanded(
                                    child: _dField(latCtrl,
                                        'خط العرض (Latitude)',
                                        isNumber: true)),
                                const SizedBox(width: 12),
                                Expanded(
                                    child: _dField(lngCtrl,
                                        'خط الطول (Longitude)',
                                        isNumber: true)),
                              ]),
                              const SizedBox(height: 4),
                              Text(
                                'المسافة القصوى التي يمكن تغطيتها من مركز المنطقة',
                                style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 10,
                                    color: Colors.grey.shade400),
                              ),
                              const SizedBox(height: 10),
                              _dField(radiusCtrl,
                                  'نطاق الخدمة (كيلومتر)',
                                  isNumber: true),
                              const SizedBox(height: 14),
                              // fees
                              Row(children: [
                                Expanded(
                                  child: _dField(
                                      baseFeeCtrl, 'رسوم الخدمة الأساسية',
                                      hint: 'ريال',
                                      isNumber: true),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _dField(
                                      perKmCtrl, 'رسوم الكيلومتر',
                                      hint: 'ريال/كم',
                                      isNumber: true),
                                ),
                              ]),
                              const SizedBox(height: 16),
                              // color
                              Row(
                                children: [
                                  const Text('لون المنطقة (للخريطة)',
                                      style: TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                  const Spacer(),
                                  ...colorOptions.map((c) =>
                                      GestureDetector(
                                        onTap: () =>
                                            setDs(() => selectedColor = c),
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                              milliseconds: 150),
                                          margin:
                                              const EdgeInsets.only(left: 6),
                                          width: 26,
                                          height: 26,
                                          decoration: BoxDecoration(
                                            color: c,
                                            shape: BoxShape.circle,
                                            border: selectedColor == c
                                                ? Border.all(
                                                    color: Colors.black54,
                                                    width: 2.5)
                                                : null,
                                          ),
                                        ),
                                      )),
                                ],
                              ),
                              const SizedBox(height: 14),
                              // active toggle
                              Row(
                                children: [
                                  Switch(
                                    value: isActive,
                                    onChanged: (v) =>
                                        setDs(() => isActive = v),
                                    activeThumbColor: brandPrimary,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'منطقة نشطة (قبول زيارات جديدة)',
                                    style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              // note
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: const Color(0xFFBFDBFE)),
                                ),
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.info_outlined,
                                        size: 14,
                                        color: Color(0xFF3B82F6)),
                                    const SizedBox(width: 6),
                                    const Expanded(
                                      child: Text(
                                        'ملاحظة: سيتم استخدام هذه الإحداثيات لحساب المسافة من المركز الرئيسي إلى موقع العميل وتحديد التكلفة الإجمالية للزيارة',
                                        style: TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 10,
                                          color: Color(0xFF1D4ED8),
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ── actions ──
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 14),
                          decoration: const BoxDecoration(
                            border: Border(
                                top: BorderSide(
                                    color: Color(0xFFE2E8F0))),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(dialCtx),
                                child: const Text('إلغاء',
                                    style: TextStyle(
                                        fontFamily: 'Cairo',
                                        color: Colors.grey)),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton(
                                onPressed: () {
                                  if (nameCtrl.text.isEmpty) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text(
                                          'الرجاء إدخال اسم المنطقة'),
                                      backgroundColor: Colors.red,
                                    ));
                                    return;
                                  }
                                  final newZone = ServiceZone(
                                    id: existing?.id ??
                                        'z${DateTime.now().millisecondsSinceEpoch}',
                                    name: nameCtrl.text,
                                    city: cityCtrl.text,
                                    lat: double.tryParse(latCtrl.text) ??
                                        24.7136,
                                    lng: double.tryParse(lngCtrl.text) ??
                                        46.6753,
                                    radiusKm:
                                        double.tryParse(radiusCtrl.text) ??
                                            15,
                                    baseFeeSar:
                                        double.tryParse(baseFeeCtrl.text) ??
                                            150,
                                    feePerKm:
                                        double.tryParse(perKmCtrl.text) ??
                                            5,
                                    color: selectedColor,
                                    isActive: isActive,
                                    visitCount: existing?.visitCount ?? 0,
                                  );

                                  setState(() {
                                    if (existing == null) {
                                      _zones.add(newZone);
                                    } else {
                                      final idx = _zones.indexWhere(
                                          (z) => z.id == existing.id);
                                      if (idx >= 0) {
                                        _zones[idx] = newZone;
                                      }
                                    }
                                  });
                                  Navigator.pop(dialCtx);
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(existing == null
                                        ? 'تمت إضافة منطقة ${newZone.name}'
                                        : 'تم تحديث منطقة ${newZone.name}'),
                                    backgroundColor: brandPrimary,
                                  ));
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F172A),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 11),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8)),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'حفظ المنطقة',
                                  style: TextStyle(
                                      fontFamily: 'Cairo',
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _dField(TextEditingController ctrl, String label,
      {String? hint, bool isNumber = false}) {
    return TextField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(
            fontFamily: 'Cairo', fontSize: 12, color: Colors.grey.shade400),
        labelStyle:
            const TextStyle(fontFamily: 'Cairo', fontSize: 12),
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: brandPrimary, width: 1.5)),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  KPI helper model
// ─────────────────────────────────────────────────────────────
class _KpiItem {
  final String label;
  final String value;
  final Color color;
  const _KpiItem(
      {required this.label, required this.value, required this.color});
}

// ─────────────────────────────────────────────────────────────
//  Map Grid Painter
// ─────────────────────────────────────────────────────────────
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 0.6;

    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
