From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: update on 2026-02-04
Date: Wed, 04 Feb 2026 21:13:57 +0000
Message-ID: <487007.c3849776057@nixpkgs.nixlore.dev>
In-Reply-To: <487007@nixpkgs.nixlore.dev>
References: <487007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487007#issuecomment-3849776057
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, just a little flakiness still with darwin I think. But, the error for lua51 is incredibly weird. It just dies instantly in checkPhase with no logs.

Hmm, usually that's a sign for a Neovim segfault.
