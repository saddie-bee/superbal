varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_brightness;

void main()
{
    vec4 tex_color = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
    tex_color.rgb *= u_brightness;
    gl_FragColor = tex_color;
}