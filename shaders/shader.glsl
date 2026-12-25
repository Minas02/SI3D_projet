#version 330

#ifdef VERTEX_SHADER
uniform mat4 mvpMatrix;
uniform mat4 mvMatrix;

layout(location = 0) in vec3 position;
layout(location = 1) in vec2 texcoord;
layout(location = 2) in vec3 normal;
// layout(location = 4) in uint material;

out vec3 vertex_normal;
out vec2 vertex_texcoord;
// flat out uint vertex_material;

void main() {
    gl_Position = mvpMatrix * vec4(position, 1);
    vertex_normal = vec3(mvMatrix * vec4(normal, 0));
    vertex_texcoord = texcoord;
    // vertex_material = material;
}
#endif

#ifdef FRAGMENT_SHADER
// #define MAX_MAT 256u
// uniform vec4 diffuseColor[MAX_MAT];

in vec3 vertex_normal;
in vec2 vertex_texcoord;

uniform sampler2D matTexture;
uniform vec3 diffuseColor;
uniform int hasTexture;

// flat in uint vertex_material;

const vec3 light_dir = normalize(vec3(0, 1, 0));

void main() {
    vec4 color;
    
    float cos_theta = max( dot(normalize(vertex_normal), normalize(light_dir)), 0.0 );

    if (hasTexture == 1) {
        color = texture(matTexture, vertex_texcoord);
    } else {
        color = vec4(diffuseColor, 1.0);
    }

    if (color.a == 0.0) {
        discard;
    }

    // if (vertex_material < MAX_MAT) {
        // color = diffuseColor[vertex_material].rgb / 256.0;
    // }

    gl_FragColor = vec4(color.rgb, color.a);
    // gl_FragColor = vec4(color, 1);
}
#endif