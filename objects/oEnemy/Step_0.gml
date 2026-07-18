event_inherited();

var _playerDistance = point_distance(x, y, oPlayer.x, oPlayer.y);

aimX = lerp(aimX, oPlayer.x, 0.1);
aimY = lerp(aimY, oPlayer.y, 0.1);

if(_playerDistance >= 100) { 
	moveSpeed = 2;
 	moveDir = point_direction(x,y, oPlayer.x, oPlayer.y);
} else if (tick >= SEC) {
	moveSpeed = 1.5; 
	moveDir = random(360); 
	tick = 0;
}