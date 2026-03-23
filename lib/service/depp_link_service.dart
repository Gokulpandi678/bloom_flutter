import 'dart:async';
import 'package:app_links/app_links.dart';

class DeepLinkService {
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _sub;

  void init(Function(Uri) onLinkReceived) {

    _sub = _appLinks.uriLinkStream.listen((uri) {
      print("Incoming deep link: $uri");
      onLinkReceived(uri);
    });

    _handleInitialLink(onLinkReceived);
  }

  void _handleInitialLink(Function(Uri) onLinkReceived) async {
    final uri = await _appLinks.getInitialLink();

    if (uri != null) {
      print("Initial deep link: $uri");
      onLinkReceived(uri);
    }
  }

  void dispose() {
    _sub?.cancel();
  }
}