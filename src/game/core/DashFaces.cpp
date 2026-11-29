#include "game/core/DashFaces.h"

#include "game/blocks/model/ModelElement.h"
#include "graphics/Material.h"

namespace dashfaces {

namespace {

bool HasTexture(const Material& material) {
    return (material.mFlags & MATERIAL_HAS_TEXTURE) != 0 && material.mTexture;
}

// Многоугольник грани - полоса или веер треугольников
template <typename Vertex>
void AddPolygon(int32 count, bool strip, Vertex vertex, const Material& material, std::vector<DashFaceTriangle>& out) {
    for (int32 i = 0; i + 2 < count; ++i) {
        DashFaceTriangle triangle;
        const int32 corner[3] = {strip ? i : 0, i + 1, i + 2};
        for (int32 k = 0; k < 3; ++k) {
            vertex(corner[k], triangle.pos[k], triangle.u[k], triangle.v[k]);
        }
        triangle.material = &material;
        out.push_back(triangle);
    }
}

} // namespace

void Scan(ModelElement& element, const Material* materials) {
    element.mDashFaces.clear();
    if (!materials || !element.mVertices) {
        return;
    }
    const MeshVertex* const verts = element.mVertices;
    if (element.mRenderFlag == ModelElement::kElementIndexed) {
        const Material& material = materials[element.mMaterialId];
        if (!HasTexture(material) || !element.mPrimData.mIndices) {
            return;
        }
        const uint16* indices = element.mPrimData.mIndices;
        for (uint32 i = 0; i + 2 < element.mPrimData.mVertsCount; i += 3) {
            AddPolygon(
                3, false, [&](int32 k, Vector3& p, float& u, float& v) {
                    const MeshVertex& vertex = verts[indices[i + k]];
                    p                        = vertex.mPos;
                    u                        = vertex.mU;
                    v                        = vertex.mV;
                },
                material,
                element.mDashFaces);
        }
        return;
    }
    if (!element.mFaces) {
        return;
    }
    for (int32 f = 0; f < element.mFacesCount; ++f) {
        const Face& face         = element.mFaces[f];
        const Material& material = materials[face.mMaterialId];
        if (!HasTexture(material)) {
            continue;
        }
        const bool ownUv = (face.mFormat & Face::kHasUV) != 0;
        AddPolygon(
            face.mVertsCount, (face.mFormat & Face::kStrip) != 0, [&](int32 k, Vector3& p, float& u, float& v) {
                const MeshVertex& vertex = verts[face.mIndices[k]];
                p                        = vertex.mPos;
                u                        = ownUv ? face.mTexU[k * face.mTexLayers] : vertex.mU;
                v                        = ownUv ? face.mTexV[k * face.mTexLayers] : vertex.mV;
            },
            material,
            element.mDashFaces);
    }
}

} // namespace dashfaces
