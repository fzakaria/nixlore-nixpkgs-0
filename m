From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.6.0 -> 0.7.1
Date: Sun, 09 Aug 2026 13:10:46 +0000
Message-ID: <550697.c5231689911@nixpkgs.nixlore.dev>
In-Reply-To: <550697@nixpkgs.nixlore.dev>
References: <550697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550697#issuecomment-5231689911
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there has been a v0.7.1 with more tests, some of them like pkg/cmdutil/TestGitRepositoryResolver requires git and i added git as nativeInstallCheckInputs
