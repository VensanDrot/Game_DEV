 // movement 
hsp = 0;
vsp = 0;
moveSpeed = 3;
// move direction
moveDir = -1;
// animation state
state = STATES.IDLE;
// animation facing 
facing = 1;
xscale = 1;
yscale = 1;
// aim direction
aimDir = 0;
// gun bool
hasGun = true;
// gun pos variables
gunx = x;
guny = y;
aimX = 0;
aimY = 0;
// gun control
gunFire = false;
gunReload = false;
// gun mags and bullets
mags = 3;
ammo = 10;

tick = 0;


//ai = ai_player

var _tempVariable = 0; // temporary variable 

function moving_function () {
    if(place_meeting(x + hsp, y, oWall)) {
        var _onePixel = sign(hsp);
        while (!place_meeting(x + _onePixel, y, oWall)) {
            x += _onePixel
        }
        hsp = 0;
    }
    x+= hsp;
    
    if(place_meeting(x, y+vsp, oWall)) {
        var _onePixel = sign(vsp);
        while (!place_meeting(x, y + _onePixel, oWall)) {
            y += _onePixel
        }
        vsp = 0;
    }
    y+= vsp;
}

function input_function () { // input from keyboard
	left_key = keyboard_check(ord("A"));
	right_key = keyboard_check(ord("D"));
	up_key = keyboard_check(ord("W"));
	down_key = keyboard_check(ord("S"));
    
    moveDir = point_direction(0,0, right_key - left_key, down_key - up_key);
    
    if (!left_key && !right_key && !up_key && !down_key) moveDir = -1;
}

function facing_based_on_weapon () {
    if(hasGun) {
        if (aimDir < 270 && aimDir > 90) facing = -1;
            else facing = 1;
    }
    else facing = sign(hsp) != 0 ? sign(hsp) : facing;
}

function reset_values () {
    gunFire = false;
    gunReload = false;
}

moving_method = function() { // moving function
	//if (left_key) hsp = -moveSpeed;
	//if (right_key) hsp = moveSpeed;
	//if (up_key) vsp = -moveSpeed;
	//if (down_key) vsp = moveSpeed;
    
    if(moveDir != -1) {
        hsp = lengthdir_x(moveSpeed, moveDir);
        vsp = lengthdir_y(moveSpeed, moveDir);
    }
}
