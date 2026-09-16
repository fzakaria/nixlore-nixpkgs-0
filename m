From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Wed, 16 Sep 2026 16:51:41 +0000
Message-ID: <557475.c5701225112@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5701225112
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this is a terribly naive question, @corngood, but why is there so much special work needed for the special case of cross-compiling riscv64? Presumably this is because other, existing platforms, are able to leverage some pre-built/released components from the official dotnet releases?

(And again, thanks to all those in this thread working on this!)
