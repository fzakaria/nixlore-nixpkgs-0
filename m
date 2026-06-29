From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_image, SDL2_ttf: split `dev` output
Date: Mon, 29 Jun 2026 11:37:14 +0000
Message-ID: <536473.c4832036875@nixpkgs.nixlore.dev>
In-Reply-To: <536473@nixpkgs.nixlore.dev>
References: <536473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536473#issuecomment-4832036875
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536473 --package SDL2_image --package SDL2_ttf`
Commit: `7eb5bba1b99672aad856202acd21508ae3649847`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- SDL2_image
- SDL2_image.dev (SDL2_image.dev.dev)
- SDL2_ttf
- SDL2_ttf.dev (SDL2_ttf.dev.dev)
```
-r--r--r-- 2 root root  70K jan.   1  1970 results/SDL2_image.dev-x86_64-linux/include/SDL2/SDL_image.h
-r--r--r-- 3 root root  958 jan.   1  1970 results/SDL2_image.dev-x86_64-linux/lib/cmake/SDL2_image/Findlibjxl.cmake
-r--r--r-- 3 root root 1,8K jan.   1  1970 results/SDL2_image.dev-x86_64-linux/lib/cmake/SDL2_image/Findwebp.cmake
-r--r--r-- 2 root root 3,9K jan.   1  1970 results/SDL2_image.dev-x86_64-linux/lib/cmake/SDL2_image/sdl2_image-config.cmake
-r--r--r-- 2 root root  351 jan.   1  1970 results/SDL2_image.dev-x86_64-linux/lib/cmake/SDL2_image/sdl2_image-config-version.cmake
-r--r--r-- 2 root root  497 jan.   1  1970 results/SDL2_image.dev-x86_64-linux/lib/pkgconfig/SDL2_image.pc
-r--r--r-- 2 root root   62 jan.   1  1970 results/SDL2_image.dev-x86_64-linux/nix-support/propagated-build-inputs
lrwxrwxrwx 3 root root   29 jan.   1  1970 results/SDL2_image-x86_64-linux/lib/libSDL2_image-2.0.so.0 -> libSDL2_image-2.0.so.0.800.12
-r-xr-xr-x 2 root root 209K jan.   1  1970 results/SDL2_image-x86_64-linux/lib/libSDL2_image-2.0.so.0.800.12
-r-xr-xr-x 2 root root 1022 jan.   1  1970 results/SDL2_image-x86_64-linux/lib/libSDL2_image.la
lrwxrwxrwx 3 root root   29 jan.   1  1970 results/SDL2_image-x86_64-linux/lib/libSDL2_image.so -> libSDL2_image-2.0.so.0.800.12
-r--r--r-- 2 root root  87K jan.   1  1970 results/SDL2_ttf.dev-x86_64-linux/include/SDL2/SDL_ttf.h
-r--r--r-- 2 root root 3,8K jan.   1  1970 results/SDL2_ttf.dev-x86_64-linux/lib/cmake/SDL2_ttf/sdl2_ttf-config.cmake
-r--r--r-- 2 root root  348 jan.   1  1970 results/SDL2_ttf.dev-x86_64-linux/lib/cmake/SDL2_ttf/sdl2_ttf-config-version.cmake
-r--r--r-- 2 root root  489 jan.   1  1970 results/SDL2_ttf.dev-x86_64-linux/lib/pkgconfig/SDL2_ttf.pc
-r--r--r-- 2 root root   60 jan.   1  1970 results/SDL2_ttf.dev-x86_64-linux/nix-support/propagated-build-inputs
lrwxrwxrwx 3 root root   27 jan.   1  1970 results/SDL2_ttf-x86_64-linux/lib/libSDL2_ttf-2.0.so.0 -> libSDL2_ttf-2.0.so.0.2400.0
-r-xr-xr-x 2 root root  91K jan.   1  1970 results/SDL2_ttf-x86_64-linux/lib/libSDL2_ttf-2.0.so.0.2400.0
-r-xr-xr-x 2 root root 1021 jan.   1  1970 results/SDL2_ttf-x86_64-linux/lib/libSDL2_ttf.la
lrwxrwxrwx 3 root root   27 jan.   1  1970 results/SDL2_ttf-x86_64-linux/lib/libSDL2_ttf.so -> libSDL2_ttf-2.0.so.0.2400.0
```
