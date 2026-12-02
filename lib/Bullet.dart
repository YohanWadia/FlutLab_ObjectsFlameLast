import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'main.dart';
import 'Tank.dart';

class Bullet extends SpriteComponent
    with CollisionCallbacks, HasGameReference<TankGame> {
  int power;
  double moveY = 300; // pixels per second

  Bullet(this.power, pos) {
    size = Vector2(20, 40);
    anchor = Anchor.center;
    position = pos;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await game.loadSprite('bullet.png');
    await add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.y = position.y - (moveY * dt);

    if (position.y < 0) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Tank) {
      other.takeDamage(power);
      removeFromParent();
    }
  }
}
