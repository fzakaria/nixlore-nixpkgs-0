From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxicloud: init at 0.5.3
Date: Mon, 06 Apr 2026 21:46:41 +0000
Message-ID: <506724.c4195191236@nixpkgs.nixlore.dev>
In-Reply-To: <506724@nixpkgs.nixlore.dev>
References: <506724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506724#issuecomment-4195191236
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for making this PR!

LGTM as far as I can tell (binary works for me but I haven't tried to set it up any further); OxiCloud 0.5.4 has released since you opened this so it's worth bumping the version before opening this for merging. Is there any reason you've left this PR as a draft? Also feel free to add yourself to the [maintainer list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix).

It's worth looking into adding configuration options similar to [Nextcloud](https://search.nixos.org/options?channel=unstable&query=nextcloud) at some point, but I'm not familiar enough with OxiCloud yet to comment any further on that.

Cheers!
