From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxscript: disable test requiring gpu
Date: Sun, 08 Mar 2026 23:05:17 +0000
Message-ID: <498052.c4020212746@nixpkgs.nixlore.dev>
In-Reply-To: <498052@nixpkgs.nixlore.dev>
References: <498052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498052#issuecomment-4020212746
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498052 --extra-nixpkgs-config '{ allowUnfree = true; rocmSupport = true; }'`
Commit: `d99eb7be6fd7c5f701ca1a254ea79aaff6217a6b`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- nixpkgs-manual
- python313Packages.onnx-asr
- python313Packages.onnx-asr.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python314Packages.onnx-asr
- python314Packages.onnx-asr.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
