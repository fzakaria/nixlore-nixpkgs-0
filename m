From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl*: enable strictDeps and __structuredAttrs
Date: Sun, 19 Apr 2026 04:50:27 +0000
Message-ID: <511298.c4275196337@nixpkgs.nixlore.dev>
In-Reply-To: <511298@nixpkgs.nixlore.dev>
References: <511298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511298#issuecomment-4275196337
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511298 --package openssl_oqs --package openssl_4_0 --package openssl_3 --package openssl_legacy --package openssl_3_6 --package openssl --package openssl_3_5`
Commit: `2b8ae0a0f1e2a1c302cab306ee8926f0214f71ba`

---
### `x86_64-linux`

  :white_check_mark: 36 packages built:

- openssl
- openssl.bin (openssl.bin.bin, openssl.bin.debug, openssl.bin.dev, openssl.bin.doc, openssl.bin.man)
- openssl.debug (openssl.debug.bin, openssl.debug.debug, openssl.debug.dev, openssl.debug.doc, openssl.debug.man)
- openssl.dev (openssl.dev.bin, openssl.dev.debug, openssl.dev.dev, openssl.dev.doc, openssl.dev.man)
- openssl.doc (openssl.doc.bin, openssl.doc.debug, openssl.doc.dev, openssl.doc.doc, openssl.doc.man)
- openssl.man (openssl.man.bin, openssl.man.debug, openssl.man.dev, openssl.man.doc, openssl.man.man)
- openssl_3
- openssl_3.bin (openssl_3.bin.bin, openssl_3.bin.debug, openssl_3.bin.dev, openssl_3.bin.doc, openssl_3.bin.man)
- openssl_3.debug (openssl_3.debug.bin, openssl_3.debug.debug, openssl_3.debug.dev, openssl_3.debug.doc, openssl_3.debug.man)
- openssl_3.dev (openssl_3.dev.bin, openssl_3.dev.debug, openssl_3.dev.dev, openssl_3.dev.doc, openssl_3.dev.man)
- openssl_3.doc (openssl_3.doc.bin, openssl_3.doc.debug, openssl_3.doc.dev, openssl_3.doc.doc, openssl_3.doc.man)
- openssl_3.man (openssl_3.man.bin, openssl_3.man.debug, openssl_3.man.dev, openssl_3.man.doc, openssl_3.man.man)
- openssl_3_5
- openssl_3_5.bin (openssl_3_5.bin.bin, openssl_3_5.bin.debug, openssl_3_5.bin.dev, openssl_3_5.bin.doc, openssl_3_5.bin.man)
- openssl_3_5.debug (openssl_3_5.debug.bin, openssl_3_5.debug.debug, openssl_3_5.debug.dev, openssl_3_5.debug.doc, openssl_3_5.debug.man)
- openssl_3_5.dev (openssl_3_5.dev.bin, openssl_3_5.dev.debug, openssl_3_5.dev.dev, openssl_3_5.dev.doc, openssl_3_5.dev.man)
- openssl_3_5.doc (openssl_3_5.doc.bin, openssl_3_5.doc.debug, openssl_3_5.doc.dev, openssl_3_5.doc.doc, openssl_3_5.doc.man)
- openssl_3_5.man (openssl_3_5.man.bin, openssl_3_5.man.debug, openssl_3_5.man.dev, openssl_3_5.man.doc, openssl_3_5.man.man)
- openssl_4_0
- openssl_4_0.bin (openssl_4_0.bin.bin, openssl_4_0.bin.debug, openssl_4_0.bin.dev, openssl_4_0.bin.doc, openssl_4_0.bin.man)
- openssl_4_0.debug (openssl_4_0.debug.bin, openssl_4_0.debug.debug, openssl_4_0.debug.dev, openssl_4_0.debug.doc, openssl_4_0.debug.man)
- openssl_4_0.dev (openssl_4_0.dev.bin, openssl_4_0.dev.debug, openssl_4_0.dev.dev, openssl_4_0.dev.doc, openssl_4_0.dev.man)
- openssl_4_0.doc (openssl_4_0.doc.bin, openssl_4_0.doc.debug, openssl_4_0.doc.dev, openssl_4_0.doc.doc, openssl_4_0.doc.man)
- openssl_4_0.man (openssl_4_0.man.bin, openssl_4_0.man.debug, openssl_4_0.man.dev, openssl_4_0.man.doc, openssl_4_0.man.man)
- openssl_legacy
- openssl_legacy.bin (openssl_legacy.bin.bin, openssl_legacy.bin.debug, openssl_legacy.bin.dev, openssl_legacy.bin.doc, openssl_legacy.bin.man)
- openssl_legacy.debug (openssl_legacy.debug.bin, openssl_legacy.debug.debug, openssl_legacy.debug.dev, openssl_legacy.debug.doc, openssl_legacy.debug.man)
- openssl_legacy.dev (openssl_legacy.dev.bin, openssl_legacy.dev.debug, openssl_legacy.dev.dev, openssl_legacy.dev.doc, openssl_legacy.dev.man)
- openssl_legacy.doc (openssl_legacy.doc.bin, openssl_legacy.doc.debug, openssl_legacy.doc.dev, openssl_legacy.doc.doc, openssl_legacy.doc.man)
- openssl_legacy.man (openssl_legacy.man.bin, openssl_legacy.man.debug, openssl_legacy.man.dev, openssl_legacy.man.doc, openssl_legacy.man.man)
- openssl_oqs
- openssl_oqs.bin (openssl_oqs.bin.bin, openssl_oqs.bin.debug, openssl_oqs.bin.dev, openssl_oqs.bin.doc, openssl_oqs.bin.man)
- openssl_oqs.debug (openssl_oqs.debug.bin, openssl_oqs.debug.debug, openssl_oqs.debug.dev, openssl_oqs.debug.doc, openssl_oqs.debug.man)
- openssl_oqs.dev (openssl_oqs.dev.bin, openssl_oqs.dev.debug, openssl_oqs.dev.dev, openssl_oqs.dev.doc, openssl_oqs.dev.man)
- openssl_oqs.doc (openssl_oqs.doc.bin, openssl_oqs.doc.debug, openssl_oqs.doc.dev, openssl_oqs.doc.doc, openssl_oqs.doc.man)
- openssl_oqs.man (openssl_oqs.man.bin, openssl_oqs.man.debug, openssl_oqs.man.dev, openssl_oqs.man.doc, openssl_oqs.man.man)
