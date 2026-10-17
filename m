From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.dulwich if Git has `withBreakingChanges = true`
Date: Sat, 17 Oct 2026 17:38:14 +0000
Message-ID: <574788.c6237807914@nixpkgs.nixlore.dev>
In-Reply-To: <574788@nixpkgs.nixlore.dev>
References: <574788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574788#issuecomment-6237807914
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and thank you. It's clearly an upstream issue. My inclination is to wait and see how upstream adapts to 3.0, but let me know if this is causing an immediate breakage so I can disable the failing tests.
