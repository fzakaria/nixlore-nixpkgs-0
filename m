From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: clean up libxcrypt fix
Date: Sat, 04 Oct 2025 16:30:37 +0000
Message-ID: <447574.r3301996364@nixpkgs.nixlore.dev>
In-Reply-To: <447574@nixpkgs.nixlore.dev>
References: <447574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447574#pullrequestreview-3301996364
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`pkgsLLVM.llvmPackages.compiler-rt` and `llvmPackages.compiler-rt` still build and `pkgsLLVM.hello` still runs on `x86_64-linux`

Reviewed-by: axelkar <axelkar@users.noreply.github.com>
