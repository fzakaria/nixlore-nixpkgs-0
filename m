From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: enable structuredAttrs, use finalAttrs
Date: Wed, 12 Aug 2026 18:36:09 +0000
Message-ID: <551629.r4919935651@nixpkgs.nixlore.dev>
In-Reply-To: <551629@nixpkgs.nixlore.dev>
References: <551629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551629#pullrequestreview-4919935651
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `gtk-doc` builds on `x86_64-linux`
- Verified that the only build output differences before vs. after this change are store path differences wrt gtk-doc

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
