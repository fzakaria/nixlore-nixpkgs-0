From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Thu, 15 Jan 2026 11:26:37 +0000
Message-ID: <480040.c3754268954@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3754268954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480040`
Commit: `845a4a129e2b14c179b7ecebb88713ffff26ddf5`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.torchao
- python314Packages.torchao.dist

  :white_check_mark: 53 packages built:

- atomic-operator
- atomic-operator.dist
- carburetor
- creds
- creds.dist
- mokuro
- mokuro.dist
- osc-cli
- osc-cli.dist
- owocr
- owocr.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.ssg
- python314Packages.ssg.dist
- tractor
- tractor.dist

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.torchao
- python314Packages.torchao.dist

  :white_check_mark: 51 packages built:

- atomic-operator
- atomic-operator.dist
- carburetor
- creds
- creds.dist
- mokuro
- mokuro.dist
- osc-cli
- osc-cli.dist
- owocr
- owocr.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.ssg
- python314Packages.ssg.dist
- tractor
- tractor.dist

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.torchao
- python314Packages.torchao.dist

  :white_check_mark: 44 packages built:

- creds
- creds.dist
- mokuro
- mokuro.dist
- osc-cli
- osc-cli.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.ssg
- python314Packages.ssg.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>                 from lib/usbd/usbd_conf.h:48,
                 from lib/usbd/usbd_def.h:55,
                 from src/device.c:8:
In function &#x27;__set_MSP&#x27;,
    inlined from &#x27;boot_st_bootloader&#x27; at src/device.c:978:5:
src/cmsis/core_cm4.h:93:28: warning: listing the stack pointer register &#x27;sp&#x27; in a clobber list is deprecated [-Wdeprecated]
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
src/cmsis/core_cm4.h:93:28: note: the value of the stack pointer after an &#x27;asm&#x27; statement must be the same as it was before the statement
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

python314Packages.llama-stack-client
<pre>[gw28] linux -- Python 3.14.2 /nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14
tests/test_models.py:757: in test_discriminated_unions_with_aliases_invalid_data
    m = construct_type(
/nix/store/kmhcdh3gv3hl9wblpvpmq3h196pr2bgw-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:502: in construct_type
    discriminator = _build_discriminated_union_meta(union=type_, meta_annotations=meta)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/kmhcdh3gv3hl9wblpvpmq3h196pr2bgw-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:672: in _build_discriminated_union_meta
    cast(CachedDiscriminatorType, union).__discriminator__ = details
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; and no __dict__ for setting new attributes
=========================== short test summary info ============================
FAILED tests/test_models.py::test_discriminated_union_case - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_overlapping_discriminators_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_nested_unions - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_unknown_variant - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_nested_discriminated_union - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_uses_cache - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_with_aliases_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
======================== 8 failed, 246 passed in 4.35s =========================</pre>

python314Packages.torchao
<pre>  File &quot;/nix/store/1317jnb7mw0hqbnmn5mrk97ycqn38p8x-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/quantization/quant_primitives.py&quot;, line 206, in &lt;module&gt;
    register_custom_op = _register_custom_op(quant_lib)
  File &quot;/nix/store/1317jnb7mw0hqbnmn5mrk97ycqn38p8x-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/utils.py&quot;, line 210, in _register_custom_op
    from torch._inductor.decomposition import register_decomposition
  File &quot;/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/_inductor/decomposition.py&quot;, line 14, in &lt;module&gt;
    import torch.ao.quantization.fx._decomposed
  File &quot;/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/__init__.py&quot;, line 3, in &lt;module&gt;
    from .prepare import prepare
  File &quot;/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/prepare.py&quot;, line 31, in &lt;module&gt;
    from torch.ao.quantization.quantizer import (
    ...&lt;6 lines&gt;...
    )
  File &quot;/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/__init__.py&quot;, line 1, in &lt;module&gt;
    from .quantizer import (
    ...&lt;8 lines&gt;...
    )
  File &quot;/nix/store/jp3dzvf16w4q3q4gnq639gqbjxzwcqhj-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/quantizer.py&quot;, line 85, in &lt;module&gt;
    EdgeOrNode.__module__ = &quot;torch.ao.quantization.quantizer.quantizer&quot;
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__module__&#x27; and no __dict__ for setting new attributes. Did you mean: &#x27;__reduce__&#x27;?</pre>

---

Error logs: `aarch64-linux`

nitrokey-fido2-firmware
<pre>rm -f tinycbor.pc
rm -f lib/libtinycbor.so*
test -e tests/Makefile &amp;&amp; make -C tests clean || :
make[2]: Leaving directory &#x27;/build/source/tinycbor&#x27;
cd ../../tinycbor/ &amp;&amp; make CC=&quot;arm-none-eabi-gcc&quot; AR=arm-none-eabi-ar \
LDFLAGS=&quot;-mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -L../../tinycbor/lib -specs=nano.specs  -specs=nosys.specs  -Wl,--gc-sections -lnosys&quot; \
CFLAGS=&quot;-Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=\&quot;app.h\&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=\&quot;2.4.1\&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3&quot;
make[2]: Entering directory &#x27;/build/source/tinycbor&#x27;
Makefile:104: warning: funopen and fopencookie unavailable, open_memstream can not be implemented and conversion to JSON will not work properly!
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborerrorstrings.o src/cborerrorstrings.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborencoder.o src/cborencoder.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborencoder_close_container_checked.o src/cborencoder_close_container_checked.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborparser.o src/cborparser.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborpretty.o src/cborpretty.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborparser_dup_string.o src/cborparser_dup_string.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborpretty_stdio.o src/cborpretty_stdio.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cbortojson.o src/cbortojson.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborvalidation.o src/cborvalidation.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3 -fPIC  -c -o src/cborerrorstrings.pic.o src/cborerrorstrings.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DS</pre>

python314Packages.llama-stack-client
<pre>[gw18] linux -- Python 3.14.2 /nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/bin/python3.14
tests/test_models.py:729: in test_discriminated_unions_invalid_data_nested_unions
    m = construct_type(
/nix/store/sai8z3cxakksiakpy4qaqndw4klhpswk-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:502: in construct_type
    discriminator = _build_discriminated_union_meta(union=type_, meta_annotations=meta)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/sai8z3cxakksiakpy4qaqndw4klhpswk-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:672: in _build_discriminated_union_meta
    cast(CachedDiscriminatorType, union).__discriminator__ = details
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; and no __dict__ for setting new attributes
=========================== short test summary info ============================
FAILED tests/test_models.py::test_discriminated_unions_with_aliases_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_overlapping_discriminators_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_nested_discriminated_union - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_unknown_variant - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_union_case - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_uses_cache - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_nested_unions - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
======================== 8 failed, 246 passed in 5.59s =========================</pre>

python314Packages.torchao
<pre>  File &quot;/nix/store/24w1i5hz5yy0rr23lfz1a6sf5gj1xri5-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/quantization/quant_primitives.py&quot;, line 206, in &lt;module&gt;
    register_custom_op = _register_custom_op(quant_lib)
  File &quot;/nix/store/24w1i5hz5yy0rr23lfz1a6sf5gj1xri5-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/utils.py&quot;, line 210, in _register_custom_op
    from torch._inductor.decomposition import register_decomposition
  File &quot;/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/_inductor/decomposition.py&quot;, line 14, in &lt;module&gt;
    import torch.ao.quantization.fx._decomposed
  File &quot;/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/__init__.py&quot;, line 3, in &lt;module&gt;
    from .prepare import prepare
  File &quot;/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/prepare.py&quot;, line 31, in &lt;module&gt;
    from torch.ao.quantization.quantizer import (
    ...&lt;6 lines&gt;...
    )
  File &quot;/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/__init__.py&quot;, line 1, in &lt;module&gt;
    from .quantizer import (
    ...&lt;8 lines&gt;...
    )
  File &quot;/nix/store/ppcrlijsykdn4m49yd145q6sswpghg7m-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/quantizer.py&quot;, line 85, in &lt;module&gt;
    EdgeOrNode.__module__ = &quot;torch.ao.quantization.quantizer.quantizer&quot;
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__module__&#x27; and no __dict__ for setting new attributes. Did you mean: &#x27;__reduce__&#x27;?</pre>

---

Error logs: `aarch64-darwin`

nitrokey-fido2-firmware
<pre>rm -f lib/libtinycbor.a
rm -f lib/libtinycbor-freestanding.a
rm -f tinycbor.pc
rm -f lib/libtinycbor.so*
test -e tests/Makefile &amp;&amp; make -C tests clean || :
make[2] : on quitte le répertoire « /nix/var/nix/builds/nix-62578-2420608620/source/tinycbor »
cd ../../tinycbor/ &amp;&amp; make CC=&quot;arm-none-eabi-gcc&quot; AR=arm-none-eabi-ar \
LDFLAGS=&quot;-mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -L../../tinycbor/lib -specs=nano.specs  -specs=nosys.specs  -Wl,--gc-sections -lnosys&quot; \
CFLAGS=&quot;-Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=\&quot;app.h\&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=\&quot;2.4.1\&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3&quot;
make[2] : on entre dans le répertoire « /nix/var/nix/builds/nix-62578-2420608620/source/tinycbor »
Makefile:104: warning: funopen and fopencookie unavailable, open_memstream can not be implemented and conversion to JSON will not work properly!
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborencoder_close_container_checked.o src/cborencoder_close_container_checked.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborerrorstrings.o src/cborerrorstrings.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborencoder.o src/cborencoder.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborparser.o src/cborparser.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborpretty.o src/cborpretty.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborparser_dup_string.o src/cborparser_dup_string.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cbortojson.o src/cbortojson.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -DSOLO_VERSION_MAJ=2 -DSOLO_VERSION_MIN=4 -DSOLO_VERSION_PATCH=1 -DSOLO_VERSION=&quot;2.4.1&quot; -Os -g3 -Os -g3  -DCBOR_PARSER_MAX_RECURSIONS=3  -c -o src/cborpretty_stdio.o src/cborpretty_stdio.c
arm-none-eabi-gcc  -I./src -std=gnu99 -Isrc/ -Isrc/cmsis/ -Ilib/ -Ilib/usbd/ -I../../fido2/ -I../../fido2/extensions -I../../tinycbor/src -I../../crypto/sha256 -I../../crypto/micro-ecc -I../../crypto/tiny-AES-c -I../../crypto/cifra/src -I../../crypto/cifra/src/ext -c -DDEBUG_LEVEL=0 -DSTM32L432xx -DAES256=1  -DUSE_FULL_LL_DRIVER -DAPP_CONFIG=&quot;app.h&quot;    -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -fdata-sections -ffunction-sections -fomit-frame-pointer -mcpu=cortex-m4 -mfpu=fpv4-s</pre>

python314Packages.llama-stack-client
<pre>[gw3] darwin -- Python 3.14.2 /nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/bin/python3.14
tests/test_models.py:814: in test_discriminated_unions_invalid_data_uses_cache
    m = construct_type(
/nix/store/2ja8w8qppjcxx5kd4gjrazrg9w5n57r8-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:502: in construct_type
    discriminator = _build_discriminated_union_meta(union=type_, meta_annotations=meta)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/2ja8w8qppjcxx5kd4gjrazrg9w5n57r8-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:672: in _build_discriminated_union_meta
    cast(CachedDiscriminatorType, union).__discriminator__ = details
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; and no __dict__ for setting new attributes
=========================== short test summary info ============================
FAILED tests/test_models.py::test_discriminated_union_case - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_unknown_variant - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_nested_discriminated_union - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_nested_unions - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_with_aliases_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_overlapping_discriminators_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_uses_cache - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
======================== 8 failed, 246 passed in 1.09s =========================</pre>

python314Packages.torchao
<pre>  File &quot;/nix/store/lfcy3nbk3afb34l2g6lv6ylfrc1l5m0a-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/quantization/quant_primitives.py&quot;, line 206, in &lt;module&gt;
    register_custom_op = _register_custom_op(quant_lib)
  File &quot;/nix/store/lfcy3nbk3afb34l2g6lv6ylfrc1l5m0a-python3.14-torchao-0.14.1/lib/python3.14/site-packages/torchao/utils.py&quot;, line 210, in _register_custom_op
    from torch._inductor.decomposition import register_decomposition
  File &quot;/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/_inductor/decomposition.py&quot;, line 14, in &lt;module&gt;
    import torch.ao.quantization.fx._decomposed
  File &quot;/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/__init__.py&quot;, line 3, in &lt;module&gt;
    from .prepare import prepare
  File &quot;/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/fx/prepare.py&quot;, line 31, in &lt;module&gt;
    from torch.ao.quantization.quantizer import (
    ...&lt;6 lines&gt;...
    )
  File &quot;/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/__init__.py&quot;, line 1, in &lt;module&gt;
    from .quantizer import (
    ...&lt;8 lines&gt;...
    )
  File &quot;/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/ao/quantization/quantizer/quantizer.py&quot;, line 85, in &lt;module&gt;
    EdgeOrNode.__module__ = &quot;torch.ao.quantization.quantizer.quantizer&quot;
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__module__&#x27; and no __dict__ for setting new attributes. Did you mean: &#x27;__reduce__&#x27;?</pre>
