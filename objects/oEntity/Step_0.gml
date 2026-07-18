aimDir = point_direction(x, y, aimX, aimY);

switch (state) {
    case STATES.IDLE:
        if(moveDir != -1) {state = STATES.RUNNING}
        hsp = 0;
        vsp = 0;
        sprite_index = sPlayerIdle;
        break;
    case STATES.RUNNING:
        if(moveDir == -1) {state = STATES.IDLE}
        //facing = sign(hsp) != 0 ? sign(hsp) : facing; remove to add weapon facing changes
        sprite_index = sPlayerRun;
        moving_method();
        break;
}

gunx = x + 3 * facing + lengthdir_x(8, aimDir);
guny = y + 6 + lengthdir_y(8, aimDir); 

facing_based_on_weapon();

moving_function();

if(gunFire) {
    if(ammo != 0) {
    var _inst = instance_create_depth(gunx, guny, depth - 1, oBullet);
    _inst.direction = aimDir;
    _inst.image_angle = aimDir; 
    ammo -= 1;
    }
}

if (gunReload) {
    if(mags != 0 && ammo != 10) {
        mags -= 1;
        ammo = 10;
    }
}

reset_values();
tick++;