import 'package:url_launcher/url_launcher.dart';

import '../models/restaurant.dart';

/// Opens the device's Google Maps app (or browser) with driving directions to
/// the restaurant. Uses an https Maps URL, which Android lets apps open without
/// extra manifest configuration.
///
/// Returns false if nothing could handle the request.
Future<bool> openDirections(Restaurant r) {
  final uri = Uri.parse(
    'https://www.google.com/maps/dir/?api=1'
    '&destination=${r.lat},${r.lng}'
    '&travelmode=driving',
  );
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
