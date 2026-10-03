import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

Future<void> openMovieUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    log("done");
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    log("not done");
    throw 'Could not launch $url';
  }
}
