From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix libffi error in cross-compiler build
Date: Thu, 19 Mar 2026 22:33:12 +0000
Message-ID: <501439.c4093711569@nixpkgs.nixlore.dev>
In-Reply-To: <501439@nixpkgs.nixlore.dev>
References: <501439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501439#issuecomment-4093711569
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do agree about vendored dependencies, it's difficult to untangle the mess of different platforms GHC's build system wants.

I'll try some alternative approaches, but in the meantime I'll leave this open.
