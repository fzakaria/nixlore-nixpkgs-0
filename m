From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn_jit: init at 9.27.0.42
Date: Mon, 19 Oct 2026 14:27:54 +0000
Message-ID: <574104.c6269628416@nixpkgs.nixlore.dev>
In-Reply-To: <574104@nixpkgs.nixlore.dev>
References: <574104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574104#issuecomment-6269628416
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574104 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' --tests`
Commit: `cc4f759c42bff5765ce902f9d646f657f06e2c2f`

---
### `x86_64-linux`

  ✅ 1 package built:

- cudaPackages.cudnn_jit
