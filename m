From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pavucontrol: symbol lookup error
Date: Mon, 08 Dec 2025 22:51:14 +0000
Message-ID: <468644.c3629354138@nixpkgs.nixlore.dev>
In-Reply-To: <468644@nixpkgs.nixlore.dev>
References: <468644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468644#issuecomment-3629354138
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on stable at rev `d542db745310b6929708d9abea513f3ff19b1341`. or by pinning your commit, so I'm not really sure what's going on here. It seems like on other distros this type of thing happens with a mismatch in versions of various libs, but that shouldn't apply here I don't think.
