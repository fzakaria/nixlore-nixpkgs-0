From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.580.82 -> 13.590.44
Date: Sun, 14 Dec 2025 16:33:54 +0000
Message-ID: <470660.c3651620807@nixpkgs.nixlore.dev>
In-Reply-To: <470660@nixpkgs.nixlore.dev>
References: <470660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470660#issuecomment-3651620807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470660`
Commit: `4b2d7f25e76d1d8c7a2bcbc7fc58ffb39a7d3ed1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 41 packages built:

- exo
- exo.dist
- gwe
- nvitop
- nvitop.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gpustat
- python312Packages.gpustat.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nvidia-ml-py
- python312Packages.nvidia-ml-py.dist
- python312Packages.pynvml
- python312Packages.pynvml.dist
- python312Packages.pytorch-bench
- python312Packages.pytorch-bench.dist
- python312Packages.scalene
- python312Packages.scalene.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- scalene (python313Packages.scalene)
- scalene.dist (python313Packages.scalene.dist)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 35 packages built:

- gwe
- nvitop
- nvitop.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gpustat
- python312Packages.gpustat.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nvidia-ml-py
- python312Packages.nvidia-ml-py.dist
- python312Packages.pynvml
- python312Packages.pynvml.dist
- python312Packages.pytorch-bench
- python312Packages.pytorch-bench.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist

---
### `x86_64-darwin`

  :white_check_mark: 32 packages built:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gpustat
- python312Packages.gpustat.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nvidia-ml-py
- python312Packages.nvidia-ml-py.dist
- python312Packages.pynvml
- python312Packages.pynvml.dist
- python312Packages.pytorch-bench
- python312Packages.pytorch-bench.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist

---
### `aarch64-darwin`

  :white_check_mark: 32 packages built:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gpustat
- python312Packages.gpustat.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nvidia-ml-py
- python312Packages.nvidia-ml-py.dist
- python312Packages.pynvml
- python312Packages.pynvml.dist
- python312Packages.pytorch-bench
- python312Packages.pytorch-bench.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
