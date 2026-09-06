From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.3.0 -> 0.4.0
Date: Sun, 06 Sep 2026 07:52:00 +0000
Message-ID: <560331.c5557852872@nixpkgs.nixlore.dev>
In-Reply-To: <560331@nixpkgs.nixlore.dev>
References: <560331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560331#issuecomment-5557852872
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560331 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `d65aa1e5cb1c8919b0d05fbd031409bfb5d79c6c`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- haskellPackages.llama-cpp-hs
- local-ai
- tabby

  :white_check_mark: 4 packages built:

- llama-cpp (llama-cpp-cuda)
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama
