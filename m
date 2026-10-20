From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Tue, 20 Oct 2026 13:26:26 +0000
Message-ID: <576185.c6291944231@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6291944231
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think i'm fit to judge this, as i do not have nor use darwin. I do however only see 6 instances of `__noChroot` in nixpkgs, which makes me hesitant to merge this.

I'll defer to @NixOS/darwin-maintainers
