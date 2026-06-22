From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Mon, 22 Jun 2026 23:56:14 +0000
Message-ID: <534207.r4548946105@nixpkgs.nixlore.dev>
In-Reply-To: <534207@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#pullrequestreview-4548946105
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’m unfamiliar with the Zig building process, but I've followed the comments here, as well as the dakra/ghostel#446 issue you opened to try and fix this upstream, and everything LGTM.

Nice job, @jian-lin, @Vonfry.

Thanks to this, I'm eager to try this package, which I wasn't aware of until the build issue on macOS came up (NixOS on x86_64 user, tho).

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
