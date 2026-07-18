viewWidth = 480;
viewHeight = 270;
scaleConst = 3;

target = oPlayer;
camera = view_camera[view_current]

xTo = 0;
yTo = 0;

surface_resize(application_surface, viewWidth, viewHeight);

camera_set_view_size(camera, viewWidth, viewHeight);

window_set_size(viewWidth*scaleConst, viewHeight*scaleConst);

display_set_gui_size(viewWidth, viewHeight);

window_center();

room_goto_next();