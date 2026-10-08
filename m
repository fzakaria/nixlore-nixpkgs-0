From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ungoogled-chromium: 154.0.8037.97-1 -> 155.0.8059.39-1
Date: Thu, 08 Oct 2026 14:40:30 +0000
Message-ID: <571753.patch.cd7dd8e64499@nixpkgs.nixlore.dev>
In-Reply-To: <571753@nixpkgs.nixlore.dev>
References: <571753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571753/commits/cd7dd8e64499a809baea00b564d0e848db8deecf
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_086471744.html

This update includes 247 security fixes.

CVEs:
CVE-2026-106382 CVE-2026-106197 CVE-2026-106358 CVE-2026-106347
CVE-2026-102322 CVE-2026-106245 CVE-2026-106327 CVE-2026-106366
CVE-2026-106258 CVE-2026-106376 CVE-2026-106308 CVE-2026-106215
CVE-2026-106369 CVE-2026-106293 CVE-2026-106377 CVE-2026-106412
CVE-2026-106243 CVE-2026-106214 CVE-2026-106364 CVE-2026-106239
CVE-2026-106426 CVE-2026-106419 CVE-2026-106396 CVE-2026-106323
CVE-2026-106231 CVE-2026-106202 CVE-2026-106273 CVE-2026-106203
CVE-2026-106332 CVE-2026-106281 CVE-2026-106298 CVE-2026-106193
CVE-2026-106255 CVE-2026-106393 CVE-2026-106227 CVE-2026-106379
CVE-2026-106211 CVE-2026-106329 CVE-2026-106248 CVE-2026-106235
CVE-2026-106257 CVE-2026-106268 CVE-2026-106278 CVE-2026-106233
CVE-2026-106318 CVE-2026-106411 CVE-2026-106423 CVE-2026-106346
CVE-2026-106190 CVE-2026-106357 CVE-2026-106240 CVE-2026-106184
CVE-2026-106383 CVE-2026-106349 CVE-2026-106421 CVE-2026-106204
CVE-2026-106200 CVE-2026-106265 CVE-2026-106238 CVE-2026-106324
CVE-2026-106420 CVE-2026-106222 CVE-2026-106208 CVE-2026-106286
CVE-2026-106181 CVE-2026-106315 CVE-2026-106274 CVE-2026-106365
CVE-2026-106267 CVE-2026-106194 CVE-2026-106313 CVE-2026-106283
CVE-2026-106291 CVE-2026-106300 CVE-2026-106314 CVE-2026-106223
CVE-2026-106242 CVE-2026-106241 CVE-2026-106381 CVE-2026-106217
CVE-2026-106425 CVE-2026-106225 CVE-2026-106363 CVE-2026-106266
CVE-2026-106189 CVE-2026-106335 CVE-2026-106415 CVE-2026-106224
CVE-2026-106185 CVE-2026-106244 CVE-2026-106407 CVE-2026-106389
CVE-2026-106397 CVE-2026-106196 CVE-2026-106414 CVE-2026-106408
CVE-2026-106261 CVE-2026-106406 CVE-2026-106290 CVE-2026-106378
CVE-2026-106198 CVE-2026-106326 CVE-2026-106354 CVE-2026-106342
CVE-2026-106424 CVE-2026-106253 CVE-2026-106279 CVE-2026-106361
CVE-2026-106402 CVE-2026-106311 CVE-2026-106246 CVE-2026-106302
CVE-2026-106416 CVE-2026-106182 CVE-2026-106282 CVE-2026-106392
CVE-2026-106188 CVE-2026-106370 CVE-2026-106356 CVE-2026-106405
CVE-2026-106322 CVE-2026-106280 CVE-2026-106206 CVE-2026-106180
CVE-2026-106303 CVE-2026-106201 CVE-2026-106333 CVE-2026-106228
CVE-2026-106289 CVE-2026-106277 CVE-2026-106410 CVE-2026-106284
CVE-2026-106209 CVE-2026-106216 CVE-2026-106328 CVE-2026-106387
CVE-2026-106400 CVE-2026-106205 CVE-2026-106213 CVE-2026-106230
CVE-2026-106367 CVE-2026-106226 CVE-2026-106229 CVE-2026-106232
CVE-2026-106391 CVE-2026-106336 CVE-2026-106403 CVE-2026-106373
CVE-2026-106301 CVE-2026-106292 CVE-2026-106262 CVE-2026-106360
CVE-2026-106375 CVE-2026-106348 CVE-2026-106307 CVE-2026-106212
CVE-2026-106398 CVE-2026-106388 CVE-2026-106271 CVE-2026-106395
CVE-2026-106304 CVE-2026-106401 CVE-2026-106330 CVE-2026-106295
CVE-2026-106352 CVE-2026-106337 CVE-2026-106263 CVE-2026-106404
CVE-2026-106183 CVE-2026-106386 CVE-2026-106351 CVE-2026-106384
CVE-2026-106207 CVE-2026-106321 CVE-2026-106210 CVE-2026-106254
CVE-2026-106372 CVE-2026-106341 CVE-2026-106409 CVE-2026-106340
CVE-2026-106276 CVE-2026-106338 CVE-2026-106317 CVE-2026-106344
CVE-2026-106359 CVE-2026-106353 CVE-2026-106312 CVE-2026-106191
CVE-2026-106250 CVE-2026-106309 CVE-2026-106187 CVE-2026-106394
CVE-2026-106306 CVE-2026-106427 CVE-2026-106252 CVE-2026-106287
CVE-2026-106297 CVE-2026-106260 CVE-2026-106362 CVE-2026-106275
CVE-2026-106199 CVE-2026-106299 CVE-2026-106422 CVE-2026-106186
CVE-2026-106247 CVE-2026-106192 CVE-2026-106399 CVE-2026-106264
CVE-2026-106285 CVE-2026-106220 CVE-2026-106417 CVE-2026-106221
CVE-2026-106259 CVE-2026-106296 CVE-2026-106249 CVE-2026-106374
CVE-2026-106380 CVE-2026-106179 CVE-2026-106368 CVE-2026-106237
CVE-2026-106331 CVE-2026-106270 CVE-2026-106350 CVE-2026-106288
CVE-2026-106305 CVE-2026-106418 CVE-2026-106343 CVE-2026-106371
CVE-2026-106256 CVE-2026-106413 CVE-2026-106339 CVE-2026-106320
CVE-2026-106195 CVE-2026-106316 CVE-2026-106385 CVE-2026-106325
CVE-2026-106390 CVE-2026-106294 CVE-2026-106334 CVE-2026-106236
CVE-2026-106251 CVE-2026-106310 CVE-2026-106345 CVE-2026-106272
CVE-2026-106355 CVE-2026-106234 CVE-2026-106269

(cherry picked from commit 739535235cb8051cab87827f8bf9aa4e6d7d78ce)
---
 .../networking/browsers/chromium/info.json    | 269 +++++++++---------
 .../browsers/chromium/ungoogled.nix           |   3 +
 2 files changed, 140 insertions(+), 132 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index f98087474409..26423e9238df 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -863,28 +863,28 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "154.0.8037.97",
+    "version": "155.0.8059.39",
     "deps": {
       "depot_tools": {
-        "rev": "c101dcbe0489c455fce7c2247bfee19680b116c3",
-        "hash": "sha256-E4ckCcnZlKfov8BnUFb0geFyWnSLisEh5RfoEuRbJf0="
+        "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
+        "hash": "sha256-sbN7Qhyoi3ay75LtkQ5TiDKTHJSTBDPRiNsf3vUZY2k="
       },
       "gn": {
-        "version": "0-unstable-2026-08-31",
-        "rev": "150a9d6ba0aa7f407aa4feeabc5f03ce9aa7e04b",
-        "hash": "sha256-2PZkXvE7GSxFhZinIwMMzz+8ObAH97vCvX4JlG11h/A="
+        "version": "0-unstable-2026-09-11",
+        "rev": "cfcd774b98f3433e18b722f9a7ff06119825b8eb",
+        "hash": "sha256-HllmWYlbBMhSXVaOjB7+ncBUF8GUdKm8LfNjiV+EdL0="
       },
       "ungoogled-patches": {
-        "rev": "154.0.8037.97-1",
-        "hash": "sha256-Wdh12r7zgD6/j4cXvGXPMlA+KG/u2LOE8YR/BAq/jPg="
+        "rev": "155.0.8059.39-1",
+        "hash": "sha256-esO3q4bemg+3y1PO/vLC71c4gf8F5bG2wkoemb/T8R8="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "b510e9d7cd3a2fbd78d0ddc42234103206c5f78d",
-        "hash": "sha256-AEolOO7VpF2DRA27gidQCmvhjj2Q71lz0qu3YEMO7fQ=",
+        "rev": "3ff7ac5a9224be9156d7f8703a06e22890aafd34",
+        "hash": "sha256-G8I4DeA17uNidommQpCj9HcezEirS0gBoEq5wWFV9Dk=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -894,8 +894,8 @@
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "949185fe89d2c78514ddaa6b8874de9415036491",
-        "hash": "sha256-k0nhDt7r7V6ORKcbABSJnRjR9SVgagiMc75dhaSPCB8="
+        "rev": "ccf6305a0bdd648ec1c873de316ca483a7136498",
+        "hash": "sha256-XyG65i7HCbCUlbGD0MLy6jZqptNbrUwA3sHN3UmWRXg="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
@@ -904,18 +904,18 @@
       },
       "src/third_party/libc++abi/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git",
-        "rev": "fc1897a2c12aa27e703c3ed48b62eba8abf4ce19",
-        "hash": "sha256-oH39u1eOso+gV3hHMJ9DFM8FzSbYMFJmWKVbOyX0VoU="
+        "rev": "14024f8f89421ba73a3d28c9b8f9fbd745d92dff",
+        "hash": "sha256-CWDCp7ocJQWbbGSI5LlTIbWmI3m+iktGChyK7BCd2bc="
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
-        "rev": "45120ee2331193c3650acc9c427ed267fab31d62",
-        "hash": "sha256-aKMX1yyADt2JiRuqDYcAI5/sEWhV5Q/GDaKQHcNCKgY="
+        "rev": "24a407d5353ad38f948f107c7d6bc2bcbb4bca24",
+        "hash": "sha256-iTGml7oLp3OW34WspZ61haElaCZ8e2dnuDSnz5xr9O8="
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "43a9a99ce4b5a04954090f8a0e74bf2786f59379",
-        "hash": "sha256-jIgvM6s0B8wCwvYukYYAjf7wCgu3hJnxcWC3pmPiO+w="
+        "rev": "91b3328166da1db7db15cb49c714d59198e56cab",
+        "hash": "sha256-B0eWDx710c3h6x4D9KLjze7HccTnBgZsH3nxwi3DrNc="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -934,8 +934,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "c3cbe61e9891506afb2075e4430a228ad7658e23",
-        "hash": "sha256-+ldn4CDCGR+VMtb6/v496zT/E5pR8LrlVzaXLAbvAjI="
+        "rev": "a88b32e46218523463a769f0ecfcb4da46649ce5",
+        "hash": "sha256-knTCscQtADecwnDD3n9WC+sFVJ6ZwRvxFyO42oL20o4="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -944,8 +944,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "80bf9559d3a4c08dde4b85abc46d190a88ffef64",
-        "hash": "sha256-L91DJpFEUuHmejDyDue43Ju1BHG226cuJ/5NwM3KeAA="
+        "rev": "0b2bc13f4fdad122a0ffc163b182a9b0f9cfdfbd",
+        "hash": "sha256-ONGxsjCSl4Oy88KNN5wMx4UTRS2tSkma0IXQSED1M+k="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -954,8 +954,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "e12217f3e133cb1029b050d893b1806d141483be",
-        "hash": "sha256-U2jOqL9RgpwA8CLJ6Ev+zw7+rOS+IRGMpcHYCz1v+PI="
+        "rev": "170484eea03a4255a388072add4232e1fadfbee4",
+        "hash": "sha256-6bR/INO0WmuqSnu2eeE2EY6Ms3lV/trpZVyweg5GA18="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -969,13 +969,13 @@
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "cf7edb26d3be2d8763595ed08fdc41f3c1b1966f",
-        "hash": "sha256-Lg2W1tx0rf+CYL41+vPLQi6SLNUwFz8oRexbnyDT4ZA="
+        "rev": "1942832354c96f0de379f491519734256fbd4f9d",
+        "hash": "sha256-w7iJkp18MM8n/8lMiIhhyUQNTMGU7a2LcwgPeM2Lxuc="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
-        "rev": "4640033b0879d78a0725fdf6b7365b00d6841cad",
-        "hash": "sha256-v1QcpAH2HBJgU2yxtgmy33B7Wu+6csBHV1kbSS2+UDE="
+        "rev": "1ae8df5e40bab28959cc182c2c0d88923059e278",
+        "hash": "sha256-HLvkIp5s1c2sDxe1F1oJDWH67uVuKXWfblZmqcoTeKM="
       },
       "src/third_party/readability/src": {
         "url": "https://chromium.googlesource.com/external/github.com/mozilla/readability.git",
@@ -989,13 +989,13 @@
       },
       "src/third_party/dav1d/libdav1d": {
         "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git",
-        "rev": "52b9d3d3ec525f5a20849145fa0e879d585f4911",
-        "hash": "sha256-WVsYrZcVQMCmfjFPFKzh5JZJY46+DnUquin9lsQclWI="
+        "rev": "a34e0685b9111b9eb1d7835ea7bea5b425dced73",
+        "hash": "sha256-fQfnZrQCoVaVj3gqWsxoloqV3nc5XpNmHkyclASoKhU="
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "38bc7fb0b3a024d05212958ae843e4ddf8c44ff1",
-        "hash": "sha256-l1naz112kynSTtFsE0LrpLSzvdGLxJJ19UMNfHvUkmw="
+        "rev": "42d0e90fe3552a2a8e95ca8e506bc19bbda12729",
+        "hash": "sha256-pfFpMkJSgkb57FsQx+PlLFQCYahrPjAaUD3dS5Orncc="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -1004,8 +1004,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "942eeceb8500349a51ff0c8c1e2670050a0777a9",
-        "hash": "sha256-Y8jL1kWIjjJNgqcODGpBJAs+HT/2pdX7noxxMRrnpbw="
+        "rev": "b9e9f840b3ed530a7f67010ee899a02a613d3586",
+        "hash": "sha256-yHxDx26pRrCEgqwS5wOC0CJlvX4fYPiqZVVJKwsNpl8="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -1024,8 +1024,8 @@
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
-        "rev": "c354d28170af04797c053d223ff53dbdb9e17b8d",
-        "hash": "sha256-bxyqAoOd3NCcH85iDCl1S/QO+SvS+zkwcwWN/sMhJp4="
+        "rev": "32cc9f03ad14135b5f6f833dba83e7e80edc256f",
+        "hash": "sha256-zDptR7qskhiSag5Q1lOQCGj9lrFwyC56BxCiONXP+C8="
       },
       "src/third_party/dawn/third_party/webgpu-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webgpu-native/webgpu-headers",
@@ -1034,8 +1034,8 @@
       },
       "src/third_party/disarm/src": {
         "url": "https://chromium.googlesource.com/external/github.com/aengelke/disarm.git",
-        "rev": "2d13d3f410a52daff1c5d8ef07d623332f372560",
-        "hash": "sha256-uQC4EhF4ytsGzc5B0uaQKDmuVIGiPDPbY275yIeyWVE="
+        "rev": "2d960dae4b4fb29dba05cfc48210fbed423f3d2c",
+        "hash": "sha256-/c1aEO+mryr77VpyJztZSmgUqGGAdOSKJuMjioH21fA="
       },
       "src/third_party/fadec/src": {
         "url": "https://chromium.googlesource.com/external/github.com/aengelke/fadec.git",
@@ -1059,13 +1059,13 @@
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "ac39ea6853833c1f18fd23614091d11855e71752",
-        "hash": "sha256-DkZphMrh7FBrtKtQ+t/IyMN1dErrUTGQKmzJBDHn3tY="
+        "rev": "b780f192ce515ed8ed358f6c0947bd7acce438b9",
+        "hash": "sha256-zdwQgFESJZhj2UcoPsuhDzayEUyNiuDuGUWoK4LkZJ4="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
-        "rev": "418aacd617897c19d960ec3e649f42ea95a6363a",
-        "hash": "sha256-/lUMLXbjhSzQYQuSBFKdrit2jiAv1oM4bhTyvpN5+bI="
+        "rev": "a9df3bd99cf8b863a92502ef906b5ddc399c2c9a",
+        "hash": "sha256-imDAHOdGarJg2zMfZ6anBnoPrxtJreG39PvGvUsQjAE="
       },
       "src/third_party/cast_core/public/src": {
         "url": "https://chromium.googlesource.com/cast_core/public",
@@ -1074,8 +1074,8 @@
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "50c971fc0958d8c1fb0adcc97f41b90042fa7c87",
-        "hash": "sha256-nRKeUAMXvz57m5WD8IVSIsWdZ++4Y09AxNtVBjxnZQA="
+        "rev": "471aa8aec31a4de79a96b72815180bc9dc71c420",
+        "hash": "sha256-MqoBBQfWEACkFSXu8bXAttbbpPCgxBOaPXTbY4vtuHo="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -1114,33 +1114,33 @@
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "437a7726d609643de0ea64d222689fca6c43cf3d",
-        "hash": "sha256-C0uQKz9R5xWL52wsofid49vO5pCryoUgWGGJVAW5CK0="
+        "rev": "385559563561c434453a599e5f14a46f411405e2",
+        "hash": "sha256-tNX9ferT6CJjDyvs4XZ07F/TqNNlUxX/1S2QdOAsMkY="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "df7f538dbac4b62cb503179a0e2f1e304fc3096d",
-        "hash": "sha256-0lYlpgim0hvcIZ8FiW7U9SrwgkxBSoQ10D1UgOSh8TY="
+        "rev": "33397fe15820ff895d88b4cd9a37e214968ef68d",
+        "hash": "sha256-dnDqtd3X9C4SU8oWvZ2wwAZnJTGM93tecjNYhmgDnL8="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "c101dcbe0489c455fce7c2247bfee19680b116c3",
-        "hash": "sha256-E4ckCcnZlKfov8BnUFb0geFyWnSLisEh5RfoEuRbJf0="
+        "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
+        "hash": "sha256-sbN7Qhyoi3ay75LtkQ5TiDKTHJSTBDPRiNsf3vUZY2k="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "66df492aaa0129d090937e933dd44c5389ab24d2",
-        "hash": "sha256-AcXxBd8+LM1OdOr0MLCSptlAOqM3qz14lxfIn6m7V6Y="
+        "rev": "cd7bfad9bba968ac23ba67e538f9e1d499991d25",
+        "hash": "sha256-DX4nNP5r3ZudpoMUDZcBopDHlVgqjR1HRn7V1cWDDf4="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
-        "rev": "199de96b345ada7c6e7e6ba3d2fa7a6911b8767d",
-        "hash": "sha256-yuEBD2XQlV3FGI/i7lTmJbCqzeBiuG1Qow8wvsppGJw="
+        "rev": "015cda307cf81e293889c0887cffff4f0aa090ce",
+        "hash": "sha256-rugOr3rlrU2itym1s6SeKmqCfkmFL915yQkoUxce5Yc="
       },
       "src/third_party/ds_store/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/ds_store.git",
-        "rev": "d93392c32b92033789e8e7590f09812f7289873b",
-        "hash": "sha256-SDoGG1HEych32Bg5J5QdqOipVPtR12iwprQn1i3cmJM="
+        "rev": "6f971c764a511f609615c6c4f5ae2a9403ff32cb",
+        "hash": "sha256-YP0YH2PTejiGSNq9psQdZM62cY95Nvt63Zvk9IbV0kA="
       },
       "src/third_party/dragonbox/src": {
         "url": "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox.git",
@@ -1149,8 +1149,8 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "e350b7eaaf48f6d315bd4e73cc082e9b5b794f79",
-        "hash": "sha256-HxWesCWomisz6o02xFpk325Xqt1F3XL/vKx+Pok05mY="
+        "rev": "9b196f65756803ab6b9ef60c9e75b6a197b8df8c",
+        "hash": "sha256-qa8QCrc2ziedXIYRZV2xc1tn8Ip0b48wjLsw7PI0eE0="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
@@ -1169,8 +1169,8 @@
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "a06d51a20a28f980b2ddc6b7d73d69b2d29bf323",
-        "hash": "sha256-x3xuk4jyNJMIWtzSXZmDqZA6yT9JUN4K2UB+LCktNd4="
+        "rev": "ba5e7eaea38b6a54157870e0085b2e8c75aa6bcb",
+        "hash": "sha256-bG4sNfVoQhTQ1bg9LerBAYgXiIIW/DPXzYgCg+wZb2U="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -1184,8 +1184,8 @@
       },
       "src/third_party/fontconfig/src": {
         "url": "https://chromium.googlesource.com/external/fontconfig.git",
-        "rev": "d17ee184e436712c2abbe14a9c0ec02fb6acf5c5",
-        "hash": "sha256-T+dLMIvSBcshcgzzxBNef587i5CZN1TXBiuvao5SVUo="
+        "rev": "478e7774a514244469424eda870ad2c029bf62a6",
+        "hash": "sha256-uw41KK4lf753libaFCOP8mTv+0mz7ia8Nt9UV8h29vM="
       },
       "src/third_party/fp16/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FP16.git",
@@ -1199,8 +1199,8 @@
       },
       "src/third_party/freetype/src": {
         "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-        "rev": "4800589f76dc62fbe523a74a59e0d4850a5dd7df",
-        "hash": "sha256-KYJa5/pj2v/xDkH/h1X0Ltd31TjLmw7oXT3dESgvW7g="
+        "rev": "5c79d6cd1ac73d70a55f3d963fb568aa32f6d794",
+        "hash": "sha256-jgR7vaLueKLmRDiCKUltvGto0XVR6f3blVTObbz9NSA="
       },
       "src/third_party/fxdiv/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git",
@@ -1209,8 +1209,8 @@
       },
       "src/third_party/harfbuzz/src": {
         "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-        "rev": "886fc1e645388080b72f6d9b06347533a0018045",
-        "hash": "sha256-7dQKoExjpm6K6ejIDJ3MEBdUF92WLH2/Bm7gxtq8vtI="
+        "rev": "f5efbbef3841bdcdc6427bde7c2971f62ac8c8f1",
+        "hash": "sha256-wUQCb2VoZ/bD/as7SBg39XCgbMzhpBFcuNy/gZmq5V0="
       },
       "src/third_party/ink/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ink.git",
@@ -1224,8 +1224,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "590f1df2c7528b39366a1a72533b6f9e9bf47d1e",
-        "hash": "sha256-2M+pn499Uu2dVCwB7XLr1DSTNcpPaYmJAmfYvJVVc3Q="
+        "rev": "d3e0f13998b13628fa8b55be52c9ddf31244668d",
+        "hash": "sha256-1+mLuGlOwdgONpHsMrXbcAdcp0ZacyDrqU4GetGsGMo="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -1269,13 +1269,13 @@
       },
       "src/third_party/libFuzzer/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt/lib/fuzzer.git",
-        "rev": "5811dc57603eac1fa0e76addedb77f72f62bfa2d",
-        "hash": "sha256-NfhWg32W2GB3zlDYX+4nrYFeka92tfg3XiGQO5vLDPo="
+        "rev": "adc3407201e641a73a551d2f1181c684c33eea56",
+        "hash": "sha256-cQSGw02XSIx8CAuDbCjVHHOxdkPsdn4Wkp3vIF9K95k="
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "94c3cf3a4391eb0bb12999128e29cbe625bad2f3",
-        "hash": "sha256-/njpN7ijmxi5uM1fAEcy+pdCLR2HGg8Mcozmt1GyVtI="
+        "rev": "846bda6f291e26b7f8fb33c8de23796129bffd12",
+        "hash": "sha256-2mEp/J/iVSny9K5ZRoB4g137saY+9FrtjwyrS7gsyPg="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -1289,13 +1289,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "441c439b9916474cac15d2822af47a9ad70674a8",
-        "hash": "sha256-2KV2hrkyyHm84slNuVpZVWOLhvGSsgNWbMQg6EKY4Bw="
+        "rev": "023743a7d78d9c7d33390c5c45b35495ea013a21",
+        "hash": "sha256-kl+OQxWi6UULdrWPIkDTCldN6UVb2itE0vTbiKu/QoQ="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "6dcab82c0389d1d1eb0978702c9faafcb89238d4",
-        "hash": "sha256-F2Ukwjnn5z8ccm35SMwKWdxinD630frVTGvBq7iL4oM="
+        "rev": "ad8f13ec73e03247bd7f8026bdc134190cdab36c",
+        "hash": "sha256-Yu+ilL+Y4U2B38HCyOGXZ4gPQqEDiHZrh/QC+siYxKM="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -1317,6 +1317,11 @@
         "rev": "2145cedef4ca2777b792cb0059d3400ee2a6153c",
         "hash": "sha256-zucA2tqNOsvjhwYQKZ5bFUC73ZF/Fu7KpBflSelvixw="
       },
+      "src/third_party/jetstream/v3.0": {
+        "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
+        "rev": "06785cf861ac44855f168cbbe829278c2802e6de",
+        "hash": "sha256-WJWIEB0atziY7Dbp3p5GU0yVx9+ODuItlePPqwMFEwI="
+      },
       "src/third_party/speedometer/main": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/Speedometer.git",
         "rev": "f866d2b077038bc85bea5edb7bff8e05cadef0b2",
@@ -1354,8 +1359,8 @@
       },
       "src/third_party/libdrm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/third_party/libdrm.git",
-        "rev": "369990d9660a387f618d0eedc341eb285016243b",
-        "hash": "sha256-kOaTjBeo4IsfWEk/JBTNId5ikrnpoc9DEjIl7DUd2yE="
+        "rev": "e984d448b8b17aab853369e6c203e53719f46de1",
+        "hash": "sha256-btHG+p8FJObTl/k04bDaRb7hclVtyijjLHqrFJ9aIM8="
       },
       "src/third_party/expat/src": {
         "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
@@ -1379,8 +1384,8 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "4ad67e90c65e365658ff9a480d3ac29ccfc6977b",
-        "hash": "sha256-GOlcK9HwfXLhLolU6OHXSTVtqSwpAhXLzscBibLQKzU="
+        "rev": "806ee32e8c8c74ca339d8c91a6d86ef58687c9f4",
+        "hash": "sha256-7vflbieL4irjt4pzkx37/JJekxkwizIEE9WkFIU4qj4="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
@@ -1404,8 +1409,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "3ffe23d874a1b454e02be57f3e025d4aa70d6de0",
-        "hash": "sha256-vVHwfBh3dXf+8lIarA6nr86DeL68afi4A0TGidUjuc8="
+        "rev": "d2413e2ca11039724ca33bb4d661ca2c94cb501e",
+        "hash": "sha256-i52RJ1uRK4fXQ3THqK2oPAwvWZAslzlb5fj7C9KjKzw="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -1419,8 +1424,8 @@
       },
       "src/third_party/libyuv": {
         "url": "https://chromium.googlesource.com/libyuv/libyuv.git",
-        "rev": "2fed9193c94d3701f36188351bd5251854762cb6",
-        "hash": "sha256-oiMn9T9zkg0HgC/jERE1x8ZoiTrteFUz3k8U41Eoz7s="
+        "rev": "2dd4257364d39c38d79465c4ddc4b93137fe729b",
+        "hash": "sha256-4buYtVyYYk+M5ni3Xz6ibfW47ZQkHJaf+bDoPyDQZnw="
       },
       "src/third_party/lss": {
         "url": "https://chromium.googlesource.com/linux-syscall-support.git",
@@ -1429,8 +1434,8 @@
       },
       "src/third_party/mac_alias/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/mac_alias.git",
-        "rev": "43cd06eb8c233140be75c106e3c673097ffb5761",
-        "hash": "sha256-WoTVRxC8FksY4oIMlDjzups3PQ0k6P1vZHS2VyCTkAg="
+        "rev": "d0c076b4562541c1509d9874f42880378245d268",
+        "hash": "sha256-bhU0/l+WnRai+hUPGUfwllkEAR9bnKbeaRLt0m/5XDE="
       },
       "src/third_party/material_color_utilities/src": {
         "url": "https://chromium.googlesource.com/external/github.com/material-foundation/material-color-utilities.git",
@@ -1464,8 +1469,8 @@
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "fb748e428dfda43d3b55f3fb8c98d933ef66aa1c",
-        "hash": "sha256-Ki6bdEHmgM/1xZWUS1Sdfb1Suvh1F00xdvoe4+j3tzw="
+        "rev": "d11342d20e542b48cc63e2d932a273c20cc99820",
+        "hash": "sha256-HFlost2NFzPiSlWMNPEQiSf+UpAddyfv3ssiTXypfeU="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
@@ -1474,8 +1479,8 @@
       },
       "src/third_party/openscreen/src/third_party/tinycbor/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/tinycbor.git",
-        "rev": "49d3a238cf4b7b7ff8cba1836803af60ca9c7dc5",
-        "hash": "sha256-tE17zlTDVMnBcynYITdyDaKCK5v9+WvpaYVzsgt7h7A="
+        "rev": "bac6648fed8c0ff3d34616e4fff7cdcca634a18e",
+        "hash": "sha256-uORje/zcnyarvycjhpbaiP8bbaqhPQn5tJ3Ewc89mRA="
       },
       "src/third_party/openxr/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenXR-SDK",
@@ -1484,13 +1489,13 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "2358b16c1947eff67f0732754af6b3c4e1715ff9",
-        "hash": "sha256-fNfpEsunhmhtp04fFbRfrKJq6J8Fy0bGysGrkJNE0yI="
+        "rev": "bc8e654f49c980f64e08067329ff35539db80610",
+        "hash": "sha256-+KsC7f5OGs9Qo2HlaVbR9T3X6RJc7qXVaxn5K2syrA0="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "5dbeaad4ceb91470a835426b52e0cb43a3e5ef10",
-        "hash": "sha256-dtzBYqnJ31+j+wz7/HOOYoeQkgcyXdkPAgqv6kT8xvo="
+        "rev": "d10115a34cfa887efd75606c460f541d1b854e23",
+        "hash": "sha256-eafcV53eS9Ldri+Lp6THX/F/ZY21DlrzTGhjinn9LYs="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -1529,8 +1534,8 @@
       },
       "src/third_party/search_engines_data/resources": {
         "url": "https://chromium.googlesource.com/external/search_engines_data.git",
-        "rev": "b9f48dc46a8172cbdd9c3923bd5a85c04458e49f",
-        "hash": "sha256-hLY4ge+lfx6ftlr+lbH+PLF5q0bx2z99hpe9IfGr/S0="
+        "rev": "1d39fffec1e14bf6f430a65b8de65669cb1479e6",
+        "hash": "sha256-Z/ADKjc1w/ejd83WUPu23cCOau3IibkWSev8jn2gaLE="
       },
       "src/third_party/sframe/src": {
         "url": "https://chromium.googlesource.com/external/github.com/cisco/sframe",
@@ -1539,8 +1544,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "2466dcf3937437e217e7f284afe0e1aae15891ce",
-        "hash": "sha256-VPP2OMkylXrIga5UnEjuLBc2XwGRI7X9S/dt2GQMOTw="
+        "rev": "29ed1e87a0a50f3d8347e988842d9d59e7573efa",
+        "hash": "sha256-K4fY0b3fUVwhix09GLSEIneTOFMAfIH5Ocjsq7lHQdI="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -1569,23 +1574,23 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "a28014403be71a9507e7a90136ecd34399411876",
-        "hash": "sha256-ylJ36QT7MeI4JqbPfjg9OkLZ+WhnRiBI0nBKQ4xI4gg="
+        "rev": "bf3e7d28d4e95c73044c538381235758004ed18c",
+        "hash": "sha256-RvP4aJ1QULi/YJTiEVRbElnmOGDlKr46BTDXh3OZs2o="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "f67457790c9c2ab67347d6fe53270e8d3df20868",
-        "hash": "sha256-D4jFev0DLZKx/00hq0NzU+W/bRM6jc48Y9r5fz/liss="
+        "rev": "e0dbf4d47f2e50652496479bd3bca678231b2062",
+        "hash": "sha256-rP8LtK/DPS6mrTCtx9ktFrIV5PrLqSXzRpH3kNeL2a8="
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "14ee2ae607c275ecc1769f83e1a05376afa20c68",
-        "hash": "sha256-YKwThfaeKve9Ye8ymQ//z0NM+g9+EwAWYMq8ZYqfxAw="
+        "rev": "634fe15e4d1e699cf3b0516a33d4148a45607870",
+        "hash": "sha256-qi4lpjU+9TvW49pfjZ/pCmBqd2qgS29OS8qAd9vUEWo="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "23076b376e06a99b4c765df5c9836d127c8bbbfc",
-        "hash": "sha256-FXn6G+2wuSSUY6+oz2g+aiI/8pFSDJtqjIoIU1cj5Mo="
+        "rev": "0f99286a3542c19097ea807f751342a89ab11e04",
+        "hash": "sha256-phPVAg9tV4J9sMLJFo4AuhR2UQSd1aCuCqlwsyA5Vcs="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -1594,38 +1599,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "496543121ce6419f23d6fa5d7194ba66c36212d2",
-        "hash": "sha256-PTD3GxQnENDngl6bf9YCmCVmvRgdBZczBosFCOCYEXU="
+        "rev": "04fd3caa1e8267e4d95c806cad901181728e1006",
+        "hash": "sha256-RFOwYoGsiGKwUWQqhq2cruLM5oZZPALShn2cR7aUwGw="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "3a2f6ea08f17f149908a17ff9ba6cba4791d7f96",
-        "hash": "sha256-kDWkBKCHsel9Pqsl+4O3RDGhp+jo/XGRqUmsUig1O0k="
+        "rev": "d6f63db7031c181c146963206da772445704d5a0",
+        "hash": "sha256-EKS63T3wA5SyGmFrjAX2tDeRmE0kQEj9uYN9CbMIijE="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "31386378257ac8653ce5b32c93baec385259ebbe",
-        "hash": "sha256-Omj3ohUnf10RzM0QSnoJvGCcURfSOa+kFo/UaKR6ruk="
+        "rev": "ee2ec5fd83dafce291024683b50dc89219333076",
+        "hash": "sha256-MrmEQKm5S1VQ827tPAOthD/zUfF5dpXRfHVEsRLOTfM="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "07e50bb6cc89025c37586efd215e2b8280670978",
-        "hash": "sha256-2t3CHuqKM7G4A4YApCTgUZn9kpCYswe+Z8QFbQj9yis="
+        "rev": "bde79ad2dd832db9180c4a6eca2e84ceb12b1bb0",
+        "hash": "sha256-uSLjQvfZ3uPSsIoiX5f+l79ZmPjmLhoR9YRfnealDWM="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "af0452ed9eedc16acbe58ef378177057d67a8d84",
-        "hash": "sha256-rlM3akwm7o8lK1BO5hmbrfiiE8nozmxaPW+vn6EthEA="
+        "rev": "462d9819e5953e064e1dcdc04d3edc5fc6bc9431",
+        "hash": "sha256-/VHOcuHXW7XkGG7ywBROFj6V/gNQJhawFT8v1gRY8mk="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "634022187b2cd1e02e4793e75cdc569ed90e1f51",
-        "hash": "sha256-RczW76DsQCO4pv4wmJKW17iZaGT/GuQ1bDVn/yHt/Hs="
+        "rev": "930a38bce146cf85c5bd7cb00fa33a66c640c0c6",
+        "hash": "sha256-HP61lk+zBbuRlP2hDZy0aBQW5N1elhKv/RXw32BK2s4="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "9ef2b8b81b6273898f37345472d87ca59d3e8d91",
-        "hash": "sha256-MgDP56c9vwj6y7fHMcZzDRC/KmiCqfvEip4H28hCXxU="
+        "rev": "e59427bc03981779b8a153e6cd84ea2b1d6bf087",
+        "hash": "sha256-56+dqNQaQPq7VzppDMZ1AdRNL3y7xQvr/JNhQZ3tVMs="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -1664,8 +1669,8 @@
       },
       "src/third_party/webgpu-cts/src": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts.git",
-        "rev": "c354d28170af04797c053d223ff53dbdb9e17b8d",
-        "hash": "sha256-bxyqAoOd3NCcH85iDCl1S/QO+SvS+zkwcwWN/sMhJp4="
+        "rev": "32cc9f03ad14135b5f6f833dba83e7e80edc256f",
+        "hash": "sha256-zDptR7qskhiSag5Q1lOQCGj9lrFwyC56BxCiONXP+C8="
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
@@ -1679,8 +1684,8 @@
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "dbaaaf413fe8c1d01c340af1a461c069960f43fc",
-        "hash": "sha256-BW6ve8ofEfDfeI/D5ZYxhJzctm63ERQ/l7Dk/ZotVmU="
+        "rev": "5bd86a2f17a35dfc986b87d058f511e45805bd1d",
+        "hash": "sha256-AkUe7F7hPHX7GasUB6k1srcbBAAwSfouhxmDtJcASbY="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -1694,13 +1699,13 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "1eb7302a49e708c5c4dc3dd473be6e60ec598d6a",
-        "hash": "sha256-TLdfmJ8w5fNg7bIujsXq7ANzXRV0BcwVhD2hpqYu5NA="
+        "rev": "3c4596adb505f51c042ee14e76731b9004524b1a",
+        "hash": "sha256-XjzaoVzAx7oqmAgt7TSEMHetMb4Ke2mxJTXTekycff4="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
-        "rev": "5d6d8e6590df210b75559a889baa9459c68d9366",
-        "hash": "sha256-lSrIC93Cke90/Xc8dqd3e/TU32tflYHYqc5fE8wglBI="
+        "rev": "401ed364fd68a81988d0fd1234358dda1262e5f0",
+        "hash": "sha256-Rxef9D8JLJcCU0MgE4OPWUQya7Ax6T+CRl804F5rx5g="
       },
       "src/third_party/zstd/src": {
         "url": "https://chromium.googlesource.com/external/github.com/facebook/zstd.git",
@@ -1709,13 +1714,13 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "b3d6849efaf11696198e15b32290e6d6b0d540c1",
-        "hash": "sha256-Z8rruB23ovlJ6BtuVfJ/OqjqdfLPSrqyaAqZi47V5Ng="
+        "rev": "56832c166a78bd1eb61068ac69876d6880eaabdf",
+        "hash": "sha256-rclBwCSmK35xXsxbcm+A7IgY5BIb0A2QV3NOz0Yi3Cc="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "73470db4a7810560ec92e8aa27ff3c6a8a36bea5",
-        "hash": "sha256-iUlZMjnYSwJgMiy+e79q/L+a7XpdOaK4aY+cd0ianFo="
+        "rev": "b61aca5681312269c2a2bb46ceb6b6f65fdd94dd",
+        "hash": "sha256-53SK4bFxeHaGI8ljM1yzAFW4FAxOPWmugKU+MX4C6Hc="
       }
     }
   }
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
index d4895b848544..9fcd9d9eabe7 100644
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation {
 
   patchPhase = ''
     sed -i '/chromium-widevine/d' patches/series
+
+    substituteInPlace utils/prune_binaries.py \
+      --replace-fail "KEEP_SUFFIXES = (" "KEEP_SUFFIXES = ('.patch', "
   '';
 
   installPhase = ''
