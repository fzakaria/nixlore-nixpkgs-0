From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure when CUDA enabled: firefox
Date: Sat, 01 Nov 2025 01:37:46 +0000
Message-ID: <457406.c3475390199@nixpkgs.nixlore.dev>
In-Reply-To: <457406@nixpkgs.nixlore.dev>
References: <457406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457406#issuecomment-3475390199
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that CUDA propagates `stdenv.cc`. Something on their end to fix, not ours.

Tagging respective CUDA maintainers of `cuda_nvcc` then:
- @ConnorBaker 
- @GaetanLepage 
- @prusnak 
- @samuela 
- @SomeoneSerge
