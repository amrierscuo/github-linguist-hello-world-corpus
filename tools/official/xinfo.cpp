// xinfo FILE.x: loads a DirectX 3D file with Microsoft's D3DX9 on a null device and prints its frames and meshes
#include <windows.h>
#include <d3d9.h>
#include <d3dx9.h>
#include <cstdio>
#include <cstdlib>
#include <cstring>

static char* copy_name(const char* s) { return s ? _strdup(s) : nullptr; }
static const char* shown(const char* s) { return s && *s ? s : "(no name)"; }

struct Loader : ID3DXAllocateHierarchy {
  STDMETHOD(CreateFrame)(LPCSTR name, LPD3DXFRAME* out) {
    D3DXFRAME* f = (D3DXFRAME*)calloc(1, sizeof(D3DXFRAME));
    f->Name = copy_name(name); D3DXMatrixIdentity(&f->TransformationMatrix); *out = f; return S_OK;
  }
  STDMETHOD(CreateMeshContainer)(LPCSTR name, CONST D3DXMESHDATA* data, CONST D3DXMATERIAL*, CONST D3DXEFFECTINSTANCE*, DWORD,
                                 CONST DWORD*, LPD3DXSKININFO, LPD3DXMESHCONTAINER* out) {
    D3DXMESHCONTAINER* m = (D3DXMESHCONTAINER*)calloc(1, sizeof(D3DXMESHCONTAINER));
    m->Name = copy_name(name); m->MeshData = *data; if (data->Type == D3DXMESHTYPE_MESH) data->pMesh->AddRef(); *out = m; return S_OK;
  }
  STDMETHOD(DestroyFrame)(LPD3DXFRAME) { return S_OK; }
  STDMETHOD(DestroyMeshContainer)(LPD3DXMESHCONTAINER) { return S_OK; }
};

static void show(const D3DXFRAME* f, int depth) {
  for (; f; f = f->pFrameSibling) {
    printf("%*sframe %s\n", depth * 2, "", shown(f->Name));
    for (const D3DXMESHCONTAINER* m = f->pMeshContainer; m; m = m->pNextMeshContainer)
      printf("%*smesh %s: %lu vertices, %lu faces\n", depth * 2 + 2, "", shown(m->Name), m->MeshData.pMesh->GetNumVertices(), m->MeshData.pMesh->GetNumFaces());
    show(f->pFrameFirstChild, depth + 1);
  }
}

int main(int argc, char** argv) {
  if (argc != 2) return 2;
  IDirect3D9* d3d = Direct3DCreate9(D3D_SDK_VERSION);
  if (!d3d) { puts("Direct3D 9 is not available"); return 3; }
  HWND window = CreateWindowA("STATIC", "xinfo", 0, 0, 0, 16, 16, nullptr, nullptr, nullptr, nullptr);
  D3DPRESENT_PARAMETERS p = {}; p.Windowed = TRUE; p.SwapEffect = D3DSWAPEFFECT_DISCARD; p.BackBufferFormat = D3DFMT_UNKNOWN; p.BackBufferWidth = p.BackBufferHeight = 16; p.hDeviceWindow = window;
  IDirect3DDevice9* device = nullptr;
  HRESULT r = d3d->CreateDevice(D3DADAPTER_DEFAULT, D3DDEVTYPE_NULLREF, window, D3DCREATE_SOFTWARE_VERTEXPROCESSING, &p, &device);
  if (FAILED(r)) { printf("CreateDevice failed: 0x%08lx\n", r); return 3; }
  Loader loader; D3DXFRAME* root = nullptr;
  r = D3DXLoadMeshHierarchyFromXA(argv[1], D3DXMESH_SYSTEMMEM, device, &loader, nullptr, &root, nullptr);
  if (FAILED(r)) { printf("D3DXLoadMeshHierarchyFromX refused the file: 0x%08lx\n", r); return 1; }
  show(root, 0);
  return 0;
}
