#include <metal_stdlib>
#include <SwiftUI/SwiftUI_Metal.h>
using namespace metal;

// Número "aleatorio" (0...1) fijo para cada punto → la textura no parpadea.
static float rotuHash(float2 p) {
    uint2 q = uint2(int2(p)) * uint2(1597334673u, 3812015801u);
    uint n = (q.x ^ q.y) * 1597334673u;
    return float(n) * (1.0 / 4294967295.0);
}

// Ruido suave (0...1).
static float rotuNoise(float2 p) {
    float2 i = floor(p);
    float2 f = fract(p);
    float a = rotuHash(i);
    float b = rotuHash(i + float2(1.0, 0.0));
    float c = rotuHash(i + float2(0.0, 1.0));
    float d = rotuHash(i + float2(1.0, 1.0));
    float2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

// Efecto "pintado con cera" sobre papel con relieve.
// La cera se queda en las crestas del papel y en los huecos asoma el papel.
// textureScale → tamaño de la textura (1 = como la ilustración)
// intensity    → fuerza del efecto (0 = color liso)
[[ stitchable ]] half4 rotuCrayon(float2 position, half4 color, float textureScale, float intensity) {
    float alpha = float(color.a);
    if (alpha <= 0.0) { return color; }

    float3 base = float3(color.rgb) / alpha;
    float2 p = position / max(textureScale, 0.01);

    // 1. Relieve del papel (muy fino)
    float tooth = rotuNoise(p / 1.1) * 0.6 + rotuNoise(p / 0.55 + 13.0) * 0.4;

    // 2. Presión del trazo: zonas más cargadas y trazos cortos en diagonal
    float clouds = rotuNoise(p / 8.0 + float2(3.0, 9.0));
    float2 rotated = float2(p.x * 0.866 + p.y * 0.5, -p.x * 0.5 + p.y * 0.866);
    float stroke = rotuNoise(float2(rotated.x / 5.0 + 20.0, rotated.y / 1.2 + 7.0));

    // 3. Rayitas donde la cera "salta"
    float ridge = 1.0 - abs(2.0 * rotuNoise(p / 2.0 + 40.0) - 1.0);
    float skip = smoothstep(0.85, 1.0, ridge) * smoothstep(0.3, 0.7, rotuNoise(p / 14.0 + float2(7.0, 3.0)));

    // Cuánta cera hay en este punto (alto = mucha cera)
    float h = tooth + (clouds - 0.5) * 0.22 + (stroke - 0.5) * 0.16 - skip * 0.2;

    // Cuánto papel asoma (0 = nada, 1 = papel)
    float paper = 0.85 * (1.0 - smoothstep(0.08, 0.20, h))
                + 0.30 * (1.0 - smoothstep(0.18, 0.48, h));
    paper = saturate(paper) * intensity;

    // Donde hay mucha cera, el color se oscurece un poco
    float dark = smoothstep(0.55, 0.9, h) * 0.25 * intensity;
    float3 wax = base * (1.0 - dark);

    // Color del papel: versión clara del mismo color
    float3 light = sqrt(base);
    light = light + (1.0 - light) * 0.25;

    float3 rgb = mix(wax, light, paper);
    return half4(half3(saturate(rgb) * alpha), color.a);
}
