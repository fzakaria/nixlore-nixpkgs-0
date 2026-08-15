From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqplayer-desktop: drop
Date: Sat, 15 Aug 2026 20:19:27 +0000
Message-ID: <520980.rc3790183745@nixpkgs.nixlore.dev>
In-Reply-To: <520980.patch.7cbe64f85a52@nixpkgs.nixlore.dev>
References: <520980@nixpkgs.nixlore.dev> <520980.patch.7cbe64f85a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520980#discussion_r3790183745
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

@yzhou216 I think "maintenance" here is supposed to refer to maintenance _in nixpkgs_, not upstream, but maybe the throw message could clarify that and maybe also point to this:

> Upstream doesn't keep old release assets so this package will just regularly break.
