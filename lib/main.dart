import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'Tank.dart';
import 'Bullet.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GameWidget(game: TankGame()),
      ),
    ),
  );
}

class TankGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late final Tank tank;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    tank = Tank(100);
    await add(tank);
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    final bullet = Bullet(25, event.localPosition.clone());
    add(bullet);
  }
}
