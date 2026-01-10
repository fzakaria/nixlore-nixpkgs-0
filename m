From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libllvm: disable `getMacOSHostVersion` on LLVM < 21
Date: Sat, 10 Jan 2026 18:40:44 +0000
Message-ID: <478778.c3733356856@nixpkgs.nixlore.dev>
In-Reply-To: <478778@nixpkgs.nixlore.dev>
References: <478778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478778#issuecomment-3733356856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this can go to `staging` for unstable, as the packages were already built prior to the builder OS upgrade.
