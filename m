From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags, astal: drop
Date: Sun, 25 Oct 2026 21:12:04 +0000
Message-ID: <564635.c6403347739@nixpkgs.nixlore.dev>
In-Reply-To: <564635@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635#issuecomment-6403347739
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's drop this after 2026-10-26 (CC #567960)

I don't quite understand what you mean by this. Tomorrow is the deadline for breaking changes, not the start of a phase where breaking changes would be allowed.

So far it has been an unwritten policy that dropping leaf packages is not considered breaking, but this PR also drops build tooling so it is a little larger in scope than that.
