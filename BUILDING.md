# Building OutRunners VR

The release is based on [cheviman/outrunners-port at `51dcffad0922`](https://github.com/cheviman/outrunners-port/tree/51dcffad09220c4c75a1fcac187355c7c2492b9f). The exact base and patch digest are in [source.json](source.json).

For a source review, open a terminal here and run

```sh
python3 prepare-source.py source
git -C source diff --cached --stat
```

This creates a new directory, checks out the pinned revision and stages the Frame patch. It also fetches the required submodules. Use `--skip-submodules` for a shorter review. Use the source directory for the build.

On Linux ARM64, use CMake, Ninja, Python 3.10+, SDL2 2.30+, X11 and OpenGL with GLX. Build OpenXR-SDK 1.1.63 with `DYNAMIC_LOADER=OFF` and `BUILD_WITH_SYSTEM_JSONCPP=OFF`. Set `OPENXR_PREFIX` to the install prefix. From the prepared source, run

```sh
cmake -S . -B build/vr -G Ninja -DORUNNERS_VR=ON -DORUNNERS_REFERENCE_TOOLS=OFF -DCMAKE_PREFIX_PATH="$OPENXR_PREFIX" -DORUNNERS_BIN_DIR="$PWD/build/vr/bin"
cmake --build build/vr --parallel 2 --target outrunners
```

Keep the font and input prompt sheets with the executable.

## Credits

The upstream font and prompt sheets are CC0. Their original credit files are in notices/. The OpenXR loader is from [Khronos OpenXR-SDK 1.1.63](https://github.com/KhronosGroup/OpenXR-SDK/tree/release-1.1.63). Its licences are in notices/.

Keep the game files outside the checkout. The installer needs Python 3.11 or newer and Bash on SteamOS.
