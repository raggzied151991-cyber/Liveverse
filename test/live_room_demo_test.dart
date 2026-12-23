import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liveverse/main.dart';
import 'package:liveverse/live/live_room_demo_screen.dart';

void main() {
  testWidgets('creator studio opens the local live-room preview', (tester) async {
    await tester.pumpWidget(const LiveverseApp());

    expect(find.text('LIVEVERSE'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await tester.pumpAndSettle();

    expect(find.text('LIVEVERSE Studio'), findsOneWidget);
    await tester.tap(find.text('Open live room preview'));
    await tester.pumpAndSettle();

    expect(find.text('LIVE ROOM · DEMO'), findsOneWidget);
    expect(find.text('Visual preview · no camera stream'), findsOneWidget);
  });

  testWidgets('recommended live room opens the demo preview', (tester) async {
    await tester.pumpWidget(const LiveverseApp());
    await tester.tap(find.text('Maya • Music & chat'));
    await tester.pumpAndSettle();

    expect(find.text('LIVE ROOM · DEMO'), findsOneWidget);
    expect(find.text('Visual preview · no camera stream'), findsOneWidget);
  });

  testWidgets('live-room demo accepts a local comment and gift tap', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LiveRoomDemoScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hello LIVEVERSE');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(find.text('You: Hello LIVEVERSE'), findsOneWidget);

    await tester.tap(find.text('Heart'));
    await tester.pump();

    expect(find.text('You sent Heart · demo'), findsOneWidget);
  });

  testWidgets('profile details can be edited in local preview', (tester) async {
    await tester.pumpWidget(const LiveverseApp());
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'A LIVEVERSE Creator');
    await tester.enterText(fields.at(1), 'creator_01');
    await tester.enterText(fields.at(2), 'Hello community');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('A LIVEVERSE Creator'), findsOneWidget);
    expect(find.text('@creator_01'), findsOneWidget);
    expect(find.text('Hello community'), findsOneWidget);
  });
}
