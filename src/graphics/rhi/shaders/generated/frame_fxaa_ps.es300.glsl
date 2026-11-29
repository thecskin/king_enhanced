#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Frame.slang (PSFxaa), не править
precision mediump float;
precision highp int;

const float _436[12] = float[](1.0, 1.0, 1.0, 1.0, 1.0, 1.5, 2.0, 2.0, 2.0, 2.0, 4.0, 8.0);

uniform highp sampler2D frameTex;

in highp vec2 vUv;
layout(location = 0) out highp vec4 rhi_FragColor;

void main()
{
    do
    {
        uvec2 vecSize = uvec2(textureSize(frameTex, 0));
        highp vec2 size;
        highp vec2 _497 = size;
        _497.x = float(vecSize.x);
        _497.y = float(vecSize.y);
        size = _497;
        highp vec2 texel = vec2(1.0) / _497;
        highp vec3 rgbM = textureLod(frameTex, vUv, 0.0).xyz;
        highp float _120 = dot(rgbM, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _125 = texel.y;
        highp vec2 _126 = vec2(0.0, _125);
        highp float _133 = dot(textureLod(frameTex, vUv + _126, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _140 = dot(textureLod(frameTex, vUv - _126, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _141 = texel.x;
        highp vec2 _142 = vec2(_141, 0.0);
        highp float _149 = dot(textureLod(frameTex, vUv - _142, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _156 = dot(textureLod(frameTex, vUv + _142, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _165 = max(_120, max(max(_133, _140), max(_149, _156)));
        highp float lumaRange = _165 - min(_120, min(min(_133, _140), min(_149, _156)));
        if (lumaRange < max(0.031199999153614044189453125, _165 * 0.125))
        {
            rhi_FragColor = vec4(rgbM, 1.0);
            break;
        }
        highp float _173 = -_141;
        highp float _181 = dot(textureLod(frameTex, vUv + vec2(_173, _125), 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _182 = -_125;
        highp float _190 = dot(textureLod(frameTex, vUv + vec2(_141, _182), 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _197 = dot(textureLod(frameTex, vUv - texel, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float _204 = dot(textureLod(frameTex, vUv + texel, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp float lumaNS = _133 + _140;
        highp float lumaWE = _149 + _156;
        highp float lumaWCorners = _181 + _197;
        highp float lumaECorners = _204 + _190;
        highp float _215 = (-2.0) * _120;
        bool horizontal = ((abs(((-2.0) * _149) + lumaWCorners) + (abs(_215 + lumaNS) * 2.0)) + abs(((-2.0) * _156) + lumaECorners)) >= ((abs(((-2.0) * _140) + (_190 + _197)) + (abs(_215 + lumaWE) * 2.0)) + abs(((-2.0) * _133) + (_181 + _204)));
        highp float luma1;
        if (horizontal)
        {
            luma1 = _133;
        }
        else
        {
            luma1 = _149;
        }
        highp float luma2;
        if (horizontal)
        {
            luma2 = _140;
        }
        else
        {
            luma2 = _156;
        }
        highp float _247 = luma1;
        highp float gradient1 = _247 - _120;
        highp float gradient2 = luma2 - _120;
        bool side1 = abs(gradient1) >= abs(gradient2);
        highp float gradient = 0.25 * max(abs(gradient1), abs(gradient2));
        highp float end1;
        highp vec2 across;
        if (horizontal)
        {
            if (side1)
            {
                end1 = _125;
            }
            else
            {
                end1 = _182;
            }
            across = vec2(0.0, end1);
        }
        else
        {
            if (side1)
            {
                end1 = _173;
            }
            else
            {
                end1 = _141;
            }
            across = vec2(end1, 0.0);
        }
        if (!side1)
        {
            luma1 = luma2;
        }
        highp float _282 = luma1;
        highp float lumaLocal = 0.5 * (_282 + _120);
        highp vec2 edgeUv = vUv + (across * 0.5);
        highp vec2 along;
        if (horizontal)
        {
            along = _142;
        }
        else
        {
            along = _126;
        }
        highp vec2 uv1_1 = edgeUv - along;
        highp vec2 uv2_1 = edgeUv + along;
        highp float end1_1 = dot(textureLod(frameTex, uv1_1, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - lumaLocal;
        highp float end2_1 = dot(textureLod(frameTex, uv2_1, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - lumaLocal;
        bool reached1 = abs(end1_1) >= gradient;
        bool reached2 = abs(end2_1) >= gradient;
        end1 = end1_1;
        highp float end2 = end2_1;
        int n = 1;
        highp vec2 uv1 = uv1_1;
        highp vec2 uv2 = uv2_1;
        bool _25;
        for (;;)
        {
            if (n < 12)
            {
                if (reached1)
                {
                    _25 = reached2;
                }
                else
                {
                    _25 = false;
                }
                _25 = !_25;
            }
            else
            {
                _25 = false;
            }
            if (!_25)
            {
                break;
            }
            if (!reached1)
            {
                highp vec2 uv1_2 = uv1 - (along * _436[n]);
                highp float end1_2 = dot(textureLod(frameTex, uv1_2, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - lumaLocal;
                reached1 = abs(end1_2) >= gradient;
                end1 = end1_2;
                uv1 = uv1_2;
            }
            if (!reached2)
            {
                highp vec2 uv2_2 = uv2 + (along * _436[n]);
                highp float end2_2 = dot(textureLod(frameTex, uv2_2, 0.0).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - lumaLocal;
                reached2 = abs(end2_2) >= gradient;
                end2 = end2_2;
                uv2 = uv2_2;
            }
            n++;
            continue;
        }
        highp float distance1;
        if (horizontal)
        {
            distance1 = vUv.x - uv1.x;
        }
        else
        {
            distance1 = vUv.y - uv1.y;
        }
        highp float distance2;
        if (horizontal)
        {
            distance2 = uv2.x - vUv.x;
        }
        else
        {
            distance2 = uv2.y - vUv.y;
        }
        if (distance1 < distance2)
        {
            luma1 = end1;
        }
        else
        {
            luma1 = end2;
        }
        highp float blend;
        if ((luma1 < 0.0) != (_120 < lumaLocal))
        {
            blend = 0.5 - (min(distance1, distance2) / (distance1 + distance2));
        }
        else
        {
            blend = 0.0;
        }
        highp float _408 = clamp(abs((0.083333335816860198974609375 * (((2.0 * (lumaNS + lumaWE)) + lumaWCorners) + lumaECorners)) - _120) / lumaRange, 0.0, 1.0);
        highp float subpixCurve = ((((-2.0) * _408) + 3.0) * _408) * _408;
        rhi_FragColor = vec4(textureLod(frameTex, vUv + (across * max(blend, (subpixCurve * subpixCurve) * 0.75)), 0.0).xyz, 1.0);
        break;
    } while(false);
}

