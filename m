From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf: modernize
Date: Thu, 13 Aug 2026 21:32:44 +0000
Message-ID: <530541.r4931780166@nixpkgs.nixlore.dev>
In-Reply-To: <530541@nixpkgs.nixlore.dev>
References: <530541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530541#pullrequestreview-4931780166
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `dconf` builds on `x86_64-linux`
- Verified output equality minus store path differences and the move of `$out/share/man` → `$man/share/man` on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
