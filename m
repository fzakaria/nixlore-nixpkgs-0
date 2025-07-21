From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add meta attribute set to cups-browsed and libppd
Date: Mon, 21 Jul 2025 08:57:14 +0000
Message-ID: <426720.c3095791194@nixpkgs.nixlore.dev>
In-Reply-To: <426720@nixpkgs.nixlore.dev>
References: <426720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426720#issuecomment-3095791194
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > feel free to add me as meta.maintainers I suppose
> 
> This needs to be done in a separate commit, maybe (now definitely) even in this small PR.
> 
> https://github.com/NixOS/nixpkgs/blob/c2f37696c4e7520bbb95bd9a30e3a58ccab85526/pkgs/README.md?plain=1#L145

To split hairs, that comment is about `maintainers/maintainer-list.nix`, not about `meta.maintainers` - adding to `meta.maintainers` doesn't necessarily need to be in a separate commit. Now that this is merged obviously further changes would need to be in a separate PR though :)
