From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix eval on unsupported systems
Date: Fri, 10 Jul 2026 10:20:17 +0000
Message-ID: <540254.c4934337225@nixpkgs.nixlore.dev>
In-Reply-To: <540254@nixpkgs.nixlore.dev>
References: <540254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540254#issuecomment-4934337225
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not knowledgeable on platforms other than the main three, nor do I know what would be the right way to add support for them in nixpkgs.
However, I feel like platforms than are known to work should at least be in `meta.platforms`.

If you have built it successfully on a `riscv64-linux` system I'm open to adding it, but I will not be able to provide any support for it. If you are willing, you can add yourself as a maintainer.
