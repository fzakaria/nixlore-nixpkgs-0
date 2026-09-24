From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.4.1 -> 0.5.0
Date: Thu, 24 Sep 2026 15:15:02 +0000
Message-ID: <566353.c5816865245@nixpkgs.nixlore.dev>
In-Reply-To: <566353@nixpkgs.nixlore.dev>
References: <566353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566353#issuecomment-5816865245
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566353 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `ba13388537bb903bb65778f18b7f605beef3c5bc`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- haskellPackages.llama-cpp-hs
- local-ai
- tabby

  ✅ 4 packages built:

- llama-cpp (llama-cpp-cuda)
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama
