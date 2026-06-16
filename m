From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Tue, 16 Jun 2026 07:30:01 +0000
Message-ID: <442730.c4716044040@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#issuecomment-4716044040
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appreciate the comments, I think they should all be resolved now. Thanks!

@ivarmedi apologies for the very delayed reply, would you still be interested to tend to this PR? If so
- Can you bump the version to `14.2.0`?
- Run `nixpkgs-review`  and post the result?

If things look good, we can merge this and we can also follow up with `nixos/modules/services` so that one can configure and host `yopass` using `nix`.

cc: @Lassulus
