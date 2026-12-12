import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

void main() {
  const childBounds = Rectangle(minX: 7, minY: 9, maxX: 20, maxY: 16);

  test('NativeView.fromAndroid preserves visible bounds and centers', () {
    AndroidNativeView androidView(
      Rectangle bounds,
      Point2D center, {
      List<AndroidNativeView> children = const [],
    }) => AndroidNativeView(
      childCount: children.length,
      isCheckable: false,
      isChecked: false,
      isClickable: false,
      isEnabled: true,
      isFocusable: false,
      isFocused: false,
      isLongClickable: false,
      isScrollable: false,
      isSelected: false,
      visibleBounds: bounds,
      visibleCenter: center,
      children: children,
    );

    const bounds = Rectangle(minX: 1, minY: 3, maxX: 40, maxY: 30);
    const center = Point2D(x: 20, y: 16);
    const childCenter = Point2D(x: 13, y: 12);
    final view = NativeView.fromAndroid(
      androidView(
        bounds,
        center,
        children: [androidView(childBounds, childCenter)],
      ),
    );

    expect(view.bounds, bounds);
    expect(view.visibleCenter, center);
    expect(view.children.single.bounds, childBounds);
    expect(view.children.single.visibleCenter, childCenter);
  });

  test('NativeView.fromIOS preserves frames without inferring centers', () {
    IOSNativeView iosView(
      Rectangle frame, {
      List<IOSNativeView> children = const [],
    }) => IOSNativeView(
      children: children,
      elementType: IOSElementType.other,
      identifier: '',
      label: '',
      title: '',
      hasFocus: false,
      isEnabled: true,
      isSelected: false,
      frame: frame,
    );

    const frame = Rectangle(minX: 1.5, minY: 3, maxX: 40, maxY: 30.75);
    final view = NativeView.fromIOS(
      iosView(frame, children: [iosView(childBounds)]),
    );

    expect(view.bounds, frame);
    expect(view.visibleCenter, isNull);
    expect(view.children.single.bounds, childBounds);
    expect(view.children.single.visibleCenter, isNull);
  });

  test('NativeView can still be constructed without geometry', () {
    final view = NativeView(
      className: null,
      text: null,
      contentDescription: null,
      focused: false,
      enabled: true,
      childCount: 0,
      resourceName: null,
      applicationPackage: null,
      children: [],
    );

    expect(view.bounds, isNull);
    expect(view.visibleCenter, isNull);
  });
}
