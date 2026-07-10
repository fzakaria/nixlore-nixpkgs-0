From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: fix build
Date: Fri, 10 Jul 2026 23:26:08 +0000
Message-ID: <540391.c4940332476@nixpkgs.nixlore.dev>
In-Reply-To: <540391@nixpkgs.nixlore.dev>
References: <540391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540391#issuecomment-4940332476
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix the build for me, but maybe it should have a comment to document why this is needed.
You could also use the patch from https://bugs.gentoo.org/969799 instead.
