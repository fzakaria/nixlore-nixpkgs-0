From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Mon, 13 Jul 2026 19:08:24 +0000
Message-ID: <541533.c4961613048@nixpkgs.nixlore.dev>
In-Reply-To: <541533@nixpkgs.nixlore.dev>
References: <541533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541533#issuecomment-4961613048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To my knowledge backporting new packages is fine. 

indeed, but the required dependencies are not backported, so either we backport them or leave it.

> At least the CodeChecker update should be backported as it fixes CVEs.

:+1: on it
