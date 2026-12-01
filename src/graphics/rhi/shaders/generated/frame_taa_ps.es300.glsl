#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из TemporalAa.slang (PSTaa), не править
precision mediump float;
precision highp int;

layout(std140) uniform TemporalAa
{
    highp vec4 gTaaSize;
    highp vec4 gTaaParams;
} TemporalAa_1;

uniform highp sampler2D tex2;
uniform highp sampler2D tex1;
uniform highp sampler2D tex0;

in highp vec2 vUv;
layout(location = 0) out highp vec4 rhi_FragColor;

void main()
{
    do
    {
        highp vec3 low = vec3(1000000000.0);
        highp vec3 high = vec3(-1000000000.0);
        highp float longest = -1.0;
        highp vec2 motion = vec2(0.0);
        highp vec3 center = vec3(0.0);
        int y = -1;
        highp vec3 sum = vec3(0.0);
        highp vec3 squares = vec3(0.0);
        bool _23;
        for (;;)
        {
            if (!(y <= 1))
            {
                break;
            }
            highp vec3 low_1 = low;
            highp vec3 high_1 = high;
            highp float longest_1 = longest;
            highp vec2 motion_1 = motion;
            highp vec3 center_1 = center;
            int x = -1;
            for (;;)
            {
                if (!(x <= 1))
                {
                    break;
                }
                int _417 = x;
                highp vec2 uv = vUv + (vec2(float(_417), float(y)) * TemporalAa_1.gTaaSize.zw);
                highp vec3 _432 = textureLod(tex0, uv, 0.0).xyz;
                highp vec3 _488 = vec3(dot(_432, vec3(0.25, 0.5, 0.25)), dot(_432, vec3(0.5, 0.0, -0.5)), dot(_432, vec3(-0.25, 0.5, -0.25)));
                if (_417 == 0)
                {
                    _23 = y == 0;
                }
                else
                {
                    _23 = false;
                }
                if (_23)
                {
                    center_1 = _488;
                }
                highp vec2 shift = textureLod(tex2, uv, 0.0).xy;
                highp float _461 = dot(shift, shift);
                if (_461 > longest_1)
                {
                    longest_1 = _461;
                    motion_1 = shift;
                }
                low_1 = min(low_1, _488);
                high_1 = max(high_1, _488);
                x++;
                sum += _488;
                squares += (_488 * _488);
                continue;
            }
            low = low_1;
            high = high_1;
            longest = longest_1;
            motion = motion_1;
            center = center_1;
            y++;
            continue;
        }
        highp vec2 historyUv = vUv - motion;
        if (TemporalAa_1.gTaaParams.x < 0.5)
        {
            _23 = true;
        }
        else
        {
            _23 = textureLod(tex2, vUv, 0.0).z > 1.5;
        }
        if (_23)
        {
            _23 = true;
        }
        else
        {
            _23 = any(lessThan(historyUv, vec2(0.0)));
        }
        if (_23)
        {
            _23 = true;
        }
        else
        {
            _23 = any(greaterThan(historyUv, vec2(1.0)));
        }
        if (_23)
        {
            rhi_FragColor = vec4(vec3((center.x + center.y) - center.z, center.x + center.z, (center.x - center.y) - center.z), 1.0);
            break;
        }
        highp vec3 mean = sum * vec3(0.111111111938953399658203125);
        highp vec3 _156 = sqrt(max((squares * vec3(0.111111111938953399658203125)) - (mean * mean), vec3(0.0)));
        highp vec2 _505 = historyUv * TemporalAa_1.gTaaSize.xy;
        highp vec2 _508 = floor(_505 - vec2(0.5));
        highp vec2 _510 = _508 + vec2(0.5);
        highp vec2 _511 = _505 - _510;
        highp vec2 _512 = _511 * 0.5;
        highp vec2 _518 = _511 * (vec2(-0.5) + (_511 * (vec2(1.0) - _512)));
        highp vec2 _519 = _511 * _511;
        highp vec2 _520 = _511 * 1.5;
        highp vec2 _531 = _511 * (vec2(0.5) + (_511 * (vec2(2.0) - _520)));
        highp vec2 _534 = _519 * (vec2(-0.5) + _512);
        highp vec2 _535 = (vec2(1.0) + (_519 * (vec2(-2.5) + _520))) + _531;
        highp vec2 _540 = (_510 + (_531 / _535)) * TemporalAa_1.gTaaSize.zw;
        highp vec2 _545 = (_508 + vec2(-0.5)) * TemporalAa_1.gTaaSize.zw;
        highp vec2 _550 = (_508 + vec2(2.5)) * TemporalAa_1.gTaaSize.zw;
        highp float _551 = _540.x;
        highp float _558 = _535.x;
        highp float _560 = _558 * _518.y;
        highp float _563 = _540.y;
        highp float _570 = _535.y;
        highp float _571 = _518.x * _570;
        highp float _578 = _558 * _570;
        highp float _588 = _534.x * _570;
        highp float _598 = _558 * _534.y;
        highp vec3 _607 = max((((((textureLod(tex1, vec2(_551, _545.y), 0.0).xyz * _560) + (textureLod(tex1, vec2(_545.x, _563), 0.0).xyz * _571)) + (textureLod(tex1, _540, 0.0).xyz * _578)) + (textureLod(tex1, vec2(_550.x, _563), 0.0).xyz * _588)) + (textureLod(tex1, vec2(_551, _550.y), 0.0).xyz * _598)) / vec3((((_560 + _571) + _578) + _588) + _598), vec3(0.0));
        highp vec3 _613 = vec3(dot(_607, vec3(0.25, 0.5, 0.25)), dot(_607, vec3(0.5, 0.0, -0.5)), dot(_607, vec3(-0.25, 0.5, -0.25)));
        highp vec3 _292 = max(low, mean - _156);
        highp vec3 _295 = min(high, mean + _156);
        highp vec3 _618 = (_292 + _295) * 0.5;
        highp vec3 _623 = _613 - _618;
        highp vec3 _625 = abs(_623 / (((_295 - _292) * 0.5) + vec3(9.9999997473787516355514526367188e-05)));
        highp float _630 = max(_625.x, max(_625.y, _625.z));
        highp vec3 _614;
        if (_630 > 1.0)
        {
            _614 = _618 + (_623 / vec3(_630));
        }
        else
        {
            _614 = _613;
        }
        highp float _346 = mix(TemporalAa_1.gTaaParams.y, TemporalAa_1.gTaaParams.z, clamp(length(motion * TemporalAa_1.gTaaSize.xy) * 0.083333335816860198974609375, 0.0, 1.0));
        highp float weightNew = _346 / (1.0 + center.x);
        highp float weightOld = (1.0 - _346) / (1.0 + _614.x);
        highp vec3 _361 = ((center * weightNew) + (_614 * weightOld)) / vec3(weightNew + weightOld);
        highp float _641 = _361.x;
        highp float _642 = _361.y;
        highp float _644 = _361.z;
        rhi_FragColor = vec4(vec3((_641 + _642) - _644, _641 + _644, (_641 - _642) - _644), 1.0);
        break;
    } while(false);
}

