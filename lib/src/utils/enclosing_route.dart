import 'package:flutter/widgets.dart';

/// The route that holds the navigator at [navigatorContext].
///
/// Looked up from the nearest proxy element above the navigator, not from
/// the navigator itself: whatever looks a route up depends on it, and a
/// navigator that depends on the route around it rebuilds every page it
/// holds whenever that route stops or starts being current, such as when a
/// dialog or sheet opens over a whole tab layout. A proxy element only hands
/// its child on again.
ModalRoute<Object?>? enclosingRouteOf(BuildContext navigatorContext) {
  Element? proxy;
  navigatorContext.visitAncestorElements((element) {
    if (element is! ProxyElement) return true;
    proxy = element;
    return false;
  });
  return ModalRoute.of(proxy ?? navigatorContext);
}
