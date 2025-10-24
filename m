From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 24 Oct 2025 00:10:58 +0000
Message-ID: <445447.c3439982357@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3439982357
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libqtdbustest` package is listed here but does not seem to have a build failure on `x86_64-linux`; that is, `nix-build -A libqtdbustest` succeeds for me on commit 1748bcf71786d6c149494df32c7b133a7ff5fc7f.
