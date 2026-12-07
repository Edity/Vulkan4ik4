#version 450

layout(location = 0) in vec3 inPosition;

// The depth-only shadow pipeline needs only the light view-projection matrix
// and the current object's model matrix. Both are small enough for push constants.
layout(push_constant) uniform ShadowPushConstants {
    mat4 lightViewProjection;
    mat4 model;
} shadowData;

void main() {
    gl_Position = shadowData.lightViewProjection *
                  shadowData.model * vec4(inPosition, 1.0);
}
