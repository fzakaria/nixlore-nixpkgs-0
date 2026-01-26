From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 08:39:14 +0000
Message-ID: <483150.c3798442126@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798442126
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, just wait for the very first PR to be merged, then continue on the next one. I know it's tedious, but honestly, it's so much easier for people reviewing.

Ok, I got rid of the magic-vlsi patch and rebased on master again.
This here should be the first one to be merged to master.
But note that "nix review" will fail because of the missing magic-vlsi fix.

Thanks for guiding me through the process. :+1:
