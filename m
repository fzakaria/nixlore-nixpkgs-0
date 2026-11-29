From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: enable __structuredAttrs
Date: Sun, 29 Nov 2026 07:52:14 +0000
Message-ID: <594289.c7252741864@nixpkgs.nixlore.dev>
In-Reply-To: <594289@nixpkgs.nixlore.dev>
References: <594289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594289#issuecomment-7252741864
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594289 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `7fde355a4c18e900b4f72a39b16b1367f9c39040`

---
### `x86_64-linux`

  ✅ 6 packages built:

- ollama-cpu
- ollama (ollama-cuda)
- ollama-vulkan
- ollama-rocm
- chatd
- alpaca
