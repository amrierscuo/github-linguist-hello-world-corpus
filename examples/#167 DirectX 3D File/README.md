# #167 DirectX 3D File

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Microsoft D3DX9 9.29.952.3111.

## Official run on December 24, 2026

Microsoft defined the .x format, and its D3DX9 library loads it. The small program [xinfo.cpp](../../tools/official/xinfo.cpp) asked D3DX9 to load the unchanged file and printed what it found:

```text
> xinfo hello.x
frame HelloWorld
  mesh GreetingTriangle: 3 vertices, 1 faces
```

A copy without the opening brace of the mesh was refused with error 0x88760390. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783167) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- The format holds shapes and prints no text: the greeting is the name of the frame.
- The model was loaded, not drawn.

## Reference run on October 8, 2026 (unofficial, not counted)

Assimp 5.3, an independent import library, read the same frame and triangle. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Import a text DirectX .x model with a HelloWorld node and an original triangle.

## Toolchain

Assimp native importer ------------------------------------------------------ 
Open Asset Import Library ("Assimp", https://github.com/assimp/assimp) 
 -- Commandline toolchain --
------------------------------------------------------ 

Version 5.3 -debug -shared -st (GIT commit 0)

## Commands and procedure

assimp version; assimp info hello.x

## Expected result

Import exit 0; node HelloWorld, a mesh, 3 vertices and a face.

## Status

syntax and behavior verified.

The greeting is represented by the node name; this format contains geometry and does not print text. FrameTransformMatrix is identity. Assimp’s native DirectX importer really loads the file; the test covers model and counts, without claiming a graphical rendering.

Actual verification of 2026-10-08T11:56:11.594568+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://learn.microsoft.com/en-us/windows/win32/direct3d9/x-files--legacy-](https://learn.microsoft.com/en-us/windows/win32/direct3d9/x-files--legacy-)
- [https://github.com/assimp/assimp](https://github.com/assimp/assimp)
- [https://learn.microsoft.com/en-us/windows/win32/direct3d9/mesh](https://learn.microsoft.com/en-us/windows/win32/direct3d9/mesh)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.x` | [hello.x](hello.x) verified |
