From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.sdk: 17.14.10+36327.8 -> 17.14.13+36414.22
Date: Fri, 15 Aug 2025 16:49:56 +0000
Message-ID: <434017.c3192146819@nixpkgs.nixlore.dev>
In-Reply-To: <434017@nixpkgs.nixlore.dev>
References: <434017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434017#issuecomment-3192146819
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `pkgsCross.aarch64-multiplatform.windows.sdk.tests`, but it doesn't seem to provide the aarch64 llvm to the passthru tests
