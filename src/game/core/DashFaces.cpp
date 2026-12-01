#include "game/core/DashFaces.h"

#include "game/blocks/model/FaceWalk.h"
#include "game/blocks/model/ModelElement.h"
#include "graphics/Material.h"

namespace dashfaces {

void Scan(ModelElement& element, const Material* materials) {
    element.mDashFaces.clear();
    facewalk::ForEachTriangle(
        element, materials, [](const Material& material) { return (material.mFlags & MATERIAL_HAS_TEXTURE) != 0 && material.mTexture; }, [&](const Material& material, const facewalk::Corner(&corner)[3]) {
            DashFaceTriangle triangle;
            for (int32 k = 0; k < 3; ++k) {
                triangle.pos[k] = corner[k].pos;
                triangle.u[k]   = corner[k].u;
                triangle.v[k]   = corner[k].v;
            }
            triangle.material = &material;
            element.mDashFaces.push_back(triangle); });
}

} // namespace dashfaces
