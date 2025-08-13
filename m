From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 17:51:10 +0000
Message-ID: <433437.c3184890281@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3184890281
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this should be reverted in full. There are *some* cases of docs here (where the alias was not changed), but there are also cases of update scripts - and IIRC, these have been changed already.

Edit: Congratz on that nice green checkmark, @MattSturgeon! Welcome!
