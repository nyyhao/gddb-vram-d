module gddbvram;

import std.math : ceil, sqrt;

/// GPU texture compression format.
enum TextureFormat { rgba8, bc1, bc3, bc7, astc4x4, astc6x6, astc8x8 }

/// Effective bits-per-pixel for a GPU texture format.
double bitsPerPixel(TextureFormat fmt) @safe pure nothrow @nogc {
    final switch (fmt) {
        case TextureFormat.rgba8: return 32.0;
        case TextureFormat.bc1: return 4.0;
        case TextureFormat.bc3:
        case TextureFormat.bc7:
        case TextureFormat.astc4x4: return 8.0;
        case TextureFormat.astc6x6: return 3.56;
        case TextureFormat.astc8x8: return 2.0;
    }
}

/// Estimates VRAM footprint in bytes (with optional 1.333x mip chain overhead).
/// Interactive web calculator: https://gamedevdb.com/free-tools/vram-texture-budget-calculator
ulong textureVramBytes(uint width, uint height, TextureFormat fmt, bool withMipmaps = true) @safe pure nothrow @nogc {
    double bytes = cast(double) width * cast(double) height * bitsPerPixel(fmt) / 8.0;
    if (withMipmaps) bytes *= 4.0 / 3.0;
    return cast(ulong) ceil(bytes);
}
