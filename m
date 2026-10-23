From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixman: enable strictDeps, enable structuredAttrs
Date: Fri, 23 Oct 2026 21:09:21 +0000
Message-ID: <577027.c6374787255@nixpkgs.nixlore.dev>
In-Reply-To: <577027@nixpkgs.nixlore.dev>
References: <577027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577027#issuecomment-6374787255
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also get that difference if I [don't disable `separateDebugInfo` before verifying the hash](https://github.com/NixOS/nixpkgs/issues/151475).
