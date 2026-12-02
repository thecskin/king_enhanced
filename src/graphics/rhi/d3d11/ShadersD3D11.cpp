#include "graphics/rhi/d3d11/ShadersD3D11.h"

#include "core/EmbeddedFile.h"

#include <cstdio>
#include <cstring>

// Байткод компилирует fxc в tools/shaders/build_shaders.py из shaders/*.slang
extern const EmbeddedFile kDxbcShaderFiles[];
extern const uint32 kDxbcShaderFilesCount;

namespace {

constexpr const char* kDxbcExtension = ".dxbc";

// "scene_mesh_vs.dxbc" с суффиксом варианта стадии перед расширением
ShaderStageD3D11 Stage(const char* name, const char* suffix = "") {
    char path[64];
    const int base = static_cast<int>(strlen(name) - strlen(kDxbcExtension));
    snprintf(path, sizeof(path), "%.*s%s%s", base, name, suffix, kDxbcExtension);
    const EmbeddedFile* const file = FindEmbeddedFile(kDxbcShaderFiles, kDxbcShaderFilesCount, path);
    if (!file) {
        return {};
    }
    return {file->mData, file->mSize};
}

// Пиксельная стадия варианта поверхности; nullptr - у программы такого варианта нет
const char* SurfacePixelFile(rhi::ProgramId id, rhi::SceneSurface surface) {
    const bool gbuffer = id >= rhi::ProgramId::Scene3DGColor && id <= rhi::ProgramId::Scene3DGMeshColorAnimated;
    const bool hdr     = id >= rhi::ProgramId::Scene3DHColor && id <= rhi::ProgramId::Scene3DHMeshColorAnimated;
    if (surface == rhi::SceneSurface::Water && (gbuffer || hdr)) {
        return hdr ? "hdr_water_ps.dxbc" : "gbuf_water_ps.dxbc";
    }
    if (surface == rhi::SceneSurface::Puddles && gbuffer) {
        return "gbuf_puddles_ps.dxbc";
    }
    return nullptr;
}

// Стадии варианта с вектором движения (build_shaders.py MOTION_SUFFIX)
constexpr const char* kMotionSuffix = "_motion";
// Пиксельная стадия с долей выборок (build_shaders.py A2C_SUFFIX)
constexpr const char* kCoverageSuffix = "_a2c";

// Стадии программы Scene3D*; suffix - вариант стадий (kMotionSuffix)
ShaderSourceD3D11 SceneSourceD3D11(rhi::ProgramId id, const char* suffix) {
    switch (id) {
        case rhi::ProgramId::Scene3DColor:
            return {Stage("scene_color_vs.dxbc", suffix), Stage("scene_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DMesh:
            return {Stage("scene_mesh_vs.dxbc", suffix), Stage("scene_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DMeshColor:
            return {Stage("scene_mesh_color_vs.dxbc", suffix), Stage("scene_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DMeshAnimated:
            return {Stage("scene_mesh_anim_vs.dxbc", suffix), Stage("scene_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DMeshColorAnimated:
            return {Stage("scene_mesh_color_anim_vs.dxbc", suffix), Stage("scene_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DGColor:
            return {Stage("gbuf_color_vs.dxbc", suffix), Stage("gbuf_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DGMesh:
            return {Stage("gbuf_mesh_vs.dxbc", suffix), Stage("gbuf_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DGMeshColor:
            return {Stage("gbuf_mesh_color_vs.dxbc", suffix), Stage("gbuf_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DGMeshAnimated:
            return {Stage("gbuf_mesh_anim_vs.dxbc", suffix), Stage("gbuf_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DGMeshColorAnimated:
            return {Stage("gbuf_mesh_color_anim_vs.dxbc", suffix), Stage("gbuf_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DHColor:
            return {Stage("gbuf_color_vs.dxbc", suffix), Stage("hdr_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DHMesh:
            return {Stage("gbuf_mesh_vs.dxbc", suffix), Stage("hdr_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DHMeshColor:
            return {Stage("gbuf_mesh_color_vs.dxbc", suffix), Stage("hdr_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DHMeshAnimated:
            return {Stage("gbuf_mesh_anim_vs.dxbc", suffix), Stage("hdr_ps.dxbc", suffix)};
        case rhi::ProgramId::Scene3DHMeshColorAnimated:
            return {Stage("gbuf_mesh_color_anim_vs.dxbc", suffix), Stage("hdr_ps.dxbc", suffix)};
        default:
            return {};
    }
}

} // namespace

ShaderSourceD3D11 GetSceneShaderSourceD3D11(rhi::ProgramId id, rhi::SceneSurface surface, bool motion, bool coverage) {
    const char* const suffix = motion ? kMotionSuffix : "";
    ShaderSourceD3D11 source = SceneSourceD3D11(id, suffix);
    if (const char* const pixel = SurfacePixelFile(id, surface)) {
        source.mPixel = Stage(pixel, suffix);
    } else if (coverage && !motion && id >= rhi::ProgramId::Scene3DColor && id <= rhi::ProgramId::Scene3DMeshColorAnimated) {
        source.mPixel = Stage("scene_ps.dxbc", kCoverageSuffix);
    }
    return source;
}

ShaderSourceD3D11 GetShaderSourceD3D11(rhi::ProgramId id) {
    switch (id) {
        case rhi::ProgramId::Scene3DColor:
        case rhi::ProgramId::Scene3DMesh:
        case rhi::ProgramId::Scene3DMeshColor:
        case rhi::ProgramId::Scene3DMeshAnimated:
        case rhi::ProgramId::Scene3DMeshColorAnimated:
        case rhi::ProgramId::Scene3DGColor:
        case rhi::ProgramId::Scene3DGMesh:
        case rhi::ProgramId::Scene3DGMeshColor:
        case rhi::ProgramId::Scene3DGMeshAnimated:
        case rhi::ProgramId::Scene3DGMeshColorAnimated:
        case rhi::ProgramId::Scene3DHColor:
        case rhi::ProgramId::Scene3DHMesh:
        case rhi::ProgramId::Scene3DHMeshColor:
        case rhi::ProgramId::Scene3DHMeshAnimated:
        case rhi::ProgramId::Scene3DHMeshColorAnimated:
            return SceneSourceD3D11(id, "");
        case rhi::ProgramId::Frame:
            return {Stage("frame_vs.dxbc"), Stage("frame_ps.dxbc")};
        case rhi::ProgramId::FrameSharp:
            return {Stage("frame_vs.dxbc"), Stage("frame_sharp_ps.dxbc")};
        case rhi::ProgramId::FrameFxaa:
            return {Stage("frame_vs.dxbc"), Stage("frame_fxaa_ps.dxbc")};
        case rhi::ProgramId::FrameFxaaRect:
            return {Stage("frame_rect_vs.dxbc"), Stage("frame_fxaa_ps.dxbc")};
        case rhi::ProgramId::FrameTaa:
            return {Stage("frame_vs.dxbc"), Stage("frame_taa_ps.dxbc")};
        case rhi::ProgramId::FrameTaaSharpen:
            return {Stage("frame_vs.dxbc"), Stage("frame_taa_sharpen_ps.dxbc")};
        case rhi::ProgramId::Sprite2D:
            return {Stage("quad2d_vs.dxbc"), Stage("sprite2d_ps.dxbc")};
        case rhi::ProgramId::Color2D:
            return {Stage("quad2d_vs.dxbc"), Stage("color2d_ps.dxbc")};
        case rhi::ProgramId::Line2D:
            return {Stage("quad2d_vs.dxbc"), Stage("line2d_ps.dxbc")};
        case rhi::ProgramId::Capture2D:
            return {Stage("quad2d_vs.dxbc"), Stage("capture2d_ps.dxbc")};
        case rhi::ProgramId::RhiTestWrite:
            return {Stage("rhitest_vs.dxbc"), Stage("rhitest_write_ps.dxbc")};
        case rhi::ProgramId::RhiTestFar:
            return {Stage("rhitest_far_vs.dxbc"), Stage("rhitest_write_ps.dxbc")};
        case rhi::ProgramId::RhiTestRead:
            return {Stage("rhitest_vs.dxbc"), Stage("rhitest_read_ps.dxbc")};
        case rhi::ProgramId::RhiTestFetch:
            return {Stage("rhitest_vs.dxbc"), Stage("rhitest_fetch_ps.dxbc")};
        case rhi::ProgramId::DeferredImport:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_import_ps.dxbc")};
        case rhi::ProgramId::DeferredLight:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_light_ps.dxbc")};
        case rhi::ProgramId::DeferredResolve:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_resolve_ps.dxbc")};
        case rhi::ProgramId::DeferredCapture:
            return {Stage("quad2d_vs.dxbc"), Stage("deferred_capture_ps.dxbc")};
        case rhi::ProgramId::DeferredDebug:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_debug_ps.dxbc")};
        case rhi::ProgramId::EnvProbeTransfer:
            return {Stage("deferred_vs.dxbc"), Stage("env_transfer_ps.dxbc")};
        case rhi::ProgramId::DeferredReflect:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_reflect_ps.dxbc")};
        case rhi::ProgramId::EnvProbeFilter:
            return {Stage("deferred_vs.dxbc"), Stage("env_filter_ps.dxbc")};
        case rhi::ProgramId::DeferredSsrSource:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_ssr_source_ps.dxbc")};
        case rhi::ProgramId::DeferredSsrTrace:
            return {Stage("deferred_vs.dxbc"), Stage("deferred_ssr_trace_ps.dxbc")};
        case rhi::ProgramId::EnvProbeFarSplit:
            return {Stage("deferred_vs.dxbc"), Stage("env_far_split_ps.dxbc")};
        case rhi::ProgramId::EnvProbeFarFill:
            return {Stage("deferred_vs.dxbc"), Stage("env_far_fill_ps.dxbc")};
    }
    return {};
}
