import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'main.dart';

class Tank extends SpriteComponent with HasGameReference<TankGame> {
  int health;

  Tank(this.health);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    size = Vector2(100, 100);
    anchor = Anchor.topCenter;
    position = Vector2(game.size.x / 2, 0);

    sprite = await game.loadSprite('tank.png');
    await add(RectangleHitbox());
  }

  void takeDamage(int power) {
    health = health - power;
    if (health <= 0) {
      removeFromParent();
    }
  }
}
