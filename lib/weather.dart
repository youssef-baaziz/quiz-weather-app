import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _cityCtrl = TextEditingController(text: 'Casablanca');
  bool _loading = false;
  String? _error;
  Map<String, dynamic>? _data;

  Future<void> _fetch() async {
    final apiKey = dotenv.env['OPENWEATHER_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      setState(() => _error = 'Missing OPENWEATHER_API_KEY in .env');
      return;
    }

    final city = _cityCtrl.text.trim();
    if (city.isEmpty) return;

    setState(() {
      _loading = true;
      _error = null;
      _data = null;
    });

    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': city,
      'appid': apiKey,
      'units': 'metric',
    });

    try {
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final json = jsonDecode(res.body) as Map<String, dynamic>;
        setState(() => _data = json);
      } else {
        setState(() => _error = 'Error ${res.statusCode}: ${res.reasonPhrase}');
      }
    } catch (e) {
      setState(() => _error = 'Network error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _cityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final main = _data?['main'] as Map<String, dynamic>?;
    final weatherList = _data?['weather'] as List<dynamic>?;
    final desc = (weatherList != null && weatherList.isNotEmpty)
        ? weatherList.first['description']?.toString()
        : null;
    final iconCode = (weatherList != null && weatherList.isNotEmpty)
        ? weatherList.first['icon']?.toString()
        : null;
    final temp = main?['temp']?.toString();
    final feels = main?['feels_like']?.toString();
    final hum = main?['humidity']?.toString();
    final pressure = main?['pressure']?.toString();
    final wind = _data?['wind'] as Map<String, dynamic>?;
    final windSpeed = wind?['speed']?.toString();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSearchBar(theme),
                const SizedBox(height: 16),
                if (_loading)
                  const LinearProgressIndicator(),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0),
                    child: Text(
                      _error!,
                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
                    ),
                  ),
                if (_data != null)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: _data == null
                        ? const SizedBox.shrink()
                        : Column(
                            key: ValueKey(_data?['name']),
                            children: [
                              const SizedBox(height: 12),
                              _WeatherHeader(
                                city: _data?['name']?.toString() ?? '',
                                description: desc ?? '',
                                temp: temp,
                                iconCode: iconCode,
                                theme: theme,
                              ),
                              const SizedBox(height: 16),
                              _WeatherDetails(
                                feels: feels,
                                hum: hum,
                                pressure: pressure,
                                windSpeed: windSpeed,
                                theme: theme,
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
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Material(
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: TextField(
        controller: _cityCtrl,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          labelText: 'Enter city',
          prefixIcon: const Icon(Icons.location_on_outlined),
          suffixIcon: IconButton(
            icon: const Icon(Icons.search),
            onPressed: _loading ? null : _fetch,
            tooltip: 'Search',
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
        onSubmitted: (_) => _fetch(),
        enabled: !_loading,
        style: theme.textTheme.titleMedium,
      ),
    );
  }
}

class _WeatherHeader extends StatelessWidget {
  final String city;
  final String description;
  final String? temp;
  final String? iconCode;
  final ThemeData theme;

  const _WeatherHeader({
    required this.city,
    required this.description,
    required this.temp,
    required this.iconCode,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final iconUrl = iconCode != null
        ? 'https://openweathermap.org/img/wn/$iconCode@4x.png'
        : null;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (iconUrl != null)
          Image.network(
            iconUrl,
            width: 72,
            height: 72,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(Icons.cloud, size: 64),
          )
        else
          const Icon(Icons.cloud, size: 64),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description.isNotEmpty
                    ? description[0].toUpperCase() + description.substring(1)
                    : '',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                temp != null ? '$temp°C' : '--',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WeatherDetails extends StatelessWidget {
  final String? feels;
  final String? hum;
  final String? pressure;
  final String? windSpeed;
  final ThemeData theme;

  const _WeatherDetails({
    required this.feels,
    required this.hum,
    required this.pressure,
    required this.windSpeed,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: [
        _detailChip(
          icon: Icons.thermostat,
          label: 'Feels like',
          value: feels != null ? '$feels°C' : '--',
          theme: theme,
        ),
        _detailChip(
          icon: Icons.water_drop,
          label: 'Humidity',
          value: hum != null ? '$hum%' : '--',
          theme: theme,
        ),
        _detailChip(
          icon: Icons.speed,
          label: 'Pressure',
          value: pressure != null ? '$pressure hPa' : '--',
          theme: theme,
        ),
        _detailChip(
          icon: Icons.air,
          label: 'Wind',
          value: windSpeed != null ? '$windSpeed m/s' : '--',
          theme: theme,
        ),
      ],
    );
  }

  Widget _detailChip({
    required IconData icon,
    required String label,
    required String value,
    required ThemeData theme,
  }) {
    return Chip(
      avatar: Icon(icon, color: theme.colorScheme.primary, size: 20),
      label: Text(
        '$label: $value',
        style: theme.textTheme.bodyMedium,
      ),
      backgroundColor: theme.colorScheme.surfaceVariant,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    );
  }
}
