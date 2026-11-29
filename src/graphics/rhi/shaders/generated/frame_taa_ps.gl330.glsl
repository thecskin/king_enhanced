#version 330
// Сгенерировано tools/shaders/build_shaders.py из TemporalAa.slang (PSTaa), не править

layout(std140) uniform TemporalAa
{
    vec4 gTaaSize;
    vec4 gTaaParams;
} TemporalAa_1;

uniform sampler2D tex2;
uniform sampler2D tex1;
uniform sampler2D tex0;

in vec2 vUv;
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    do
    {
        vec3 low = vec3(1000000000.0);
        vec3 high = vec3(-1000000000.0);
        float longest = -1.0;
        vec2 motion = vec2(0.0);
        vec3 center = vec3(0.0);
        int y = -1;
        vec3 sum = vec3(0.0);
        vec3 squares = vec3(0.0);
        bool _23;
        for (;;)
        {
            if (!(y <= 1))
            {
                break;
            }
            vec3 low_1 = low;
            vec3 high_1 = high;
            float longest_1 = longest;
            vec2 motion_1 = motion;
            vec3 center_1 = center;
            int x = -1;
            for (;;)
            {
                if (!(x <= 1))
                {
                    break;
                }
                int _417 = x;
                vec2 uv = vUv + (vec2(float(_417), float(y)) * TemporalAa_1.gTaaSize.zw);
                vec3 _432 = textureLod(tex0, uv, 0.0).xyz;
                vec3 _488 = vec3(dot(_432, vec3(0.25, 0.5, 0.25)), dot(_432, vec3(0.5, 0.0, -0.5)), dot(_432, vec3(-0.25, 0.5, -0.25)));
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
                vec2 shift = textureLod(tex2, uv, 0.0).xy;
                float _461 = dot(shift, shift);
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
        vec2 historyUv = vUv - motion;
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
        vec3 mean = sum * vec3(0.111111111938953399658203125);
        vec3 _156 = sqrt(max((squares * vec3(0.111111111938953399658203125)) - (mean * mean), vec3(0.0)));
        vec2 _505 = historyUv * TemporalAa_1.gTaaSize.xy;
        vec2 _508 = floor(_505 - vec2(0.5));
        vec2 _510 = _508 + vec2(0.5);
        vec2 _511 = _505 - _510;
        vec2 _512 = _511 * 0.5;
        vec2 _518 = _511 * (vec2(-0.5) + (_511 * (vec2(1.0) - _512)));
        vec2 _519 = _511 * _511;
        vec2 _520 = _511 * 1.5;
        vec2 _531 = _511 * (vec2(0.5) + (_511 * (vec2(2.0) - _520)));
        vec2 _534 = _519 * (vec2(-0.5) + _512);
        vec2 _535 = (vec2(1.0) + (_519 * (vec2(-2.5) + _520))) + _531;
        vec2 _540 = (_510 + (_531 / _535)) * TemporalAa_1.gTaaSize.zw;
        vec2 _545 = (_508 + vec2(-0.5)) * TemporalAa_1.gTaaSize.zw;
        vec2 _550 = (_508 + vec2(2.5)) * TemporalAa_1.gTaaSize.zw;
        float _551 = _540.x;
        float _558 = _535.x;
        float _560 = _558 * _518.y;
        float _563 = _540.y;
        float _570 = _535.y;
        float _571 = _518.x * _570;
        float _578 = _558 * _570;
        float _588 = _534.x * _570;
        float _598 = _558 * _534.y;
        vec3 _607 = max((((((textureLod(tex1, vec2(_551, _545.y), 0.0).xyz * _560) + (textureLod(tex1, vec2(_545.x, _563), 0.0).xyz * _571)) + (textureLod(tex1, _540, 0.0).xyz * _578)) + (textureLod(tex1, vec2(_550.x, _563), 0.0).xyz * _588)) + (textureLod(tex1, vec2(_551, _550.y), 0.0).xyz * _598)) / vec3((((_560 + _571) + _578) + _588) + _598), vec3(0.0));
        vec3 _613 = vec3(dot(_607, vec3(0.25, 0.5, 0.25)), dot(_607, vec3(0.5, 0.0, -0.5)), dot(_607, vec3(-0.25, 0.5, -0.25)));
        vec3 _292 = max(low, mean - _156);
        vec3 _295 = min(high, mean + _156);
        vec3 _618 = (_292 + _295) * 0.5;
        vec3 _623 = _613 - _618;
        vec3 _625 = abs(_623 / (((_295 - _292) * 0.5) + vec3(9.9999997473787516355514526367188e-05)));
        float _630 = max(_625.x, max(_625.y, _625.z));
        vec3 _614;
        if (_630 > 1.0)
        {
            _614 = _618 + (_623 / vec3(_630));
        }
        else
        {
            _614 = _613;
        }
        float _346 = mix(TemporalAa_1.gTaaParams.y, TemporalAa_1.gTaaParams.z, clamp(length(motion * TemporalAa_1.gTaaSize.xy) * 0.083333335816860198974609375, 0.0, 1.0));
        float weightNew = _346 / (1.0 + center.x);
        float weightOld = (1.0 - _346) / (1.0 + _614.x);
        vec3 _361 = ((center * weightNew) + (_614 * weightOld)) / vec3(weightNew + weightOld);
        float _641 = _361.x;
        float _642 = _361.y;
        float _644 = _361.z;
        rhi_FragColor = vec4(vec3((_641 + _642) - _644, _641 + _644, (_641 - _642) - _644), 1.0);
        break;
    } while(false);
}

