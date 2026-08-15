From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libevent: enable strictDeps, enable structuredAttrs, modernize
Date: Sat, 15 Aug 2026 11:51:42 +0000
Message-ID: <551849.c5302094425@nixpkgs.nixlore.dev>
In-Reply-To: <551849@nixpkgs.nixlore.dev>
References: <551849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551849#issuecomment-5302094425
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also checked it by using `nix store make-content-addressed` before / after the changes (cherry-picked onto master) and this confirms no changes.
