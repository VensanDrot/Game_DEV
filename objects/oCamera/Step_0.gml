if (instance_exists(target)) {
    xTo = target.x;
    yTo  = target.y;
}

x = lerp(x, xTo, 0.1);
y = lerp(y, yTo, 0.1);

camera_set_view_pos(camera, x - VIEWWHALF, y - VIEWHHALF);