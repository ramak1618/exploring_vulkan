#version 450

layout(location = 0) in vec3 inpos;
layout(location = 1) in vec4 incolorsize;

layout(location = 0) out vec3 outcolor;

layout(binding = 0) uniform readonly camera {
    mat4 view;
    mat4 proj;
} cam;

void main() {
    vec4 view_coord = cam.view * vec4(inpos, 1.0);
    gl_Position = cam.proj * view_coord;
    outcolor = incolorsize.xyz ;
    gl_PointSize = incolorsize.w / (view_coord.z);
}
