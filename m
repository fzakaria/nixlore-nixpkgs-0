From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lxde: various updates / cleanup
Date: Tue, 26 Aug 2025 21:27:38 +0000
Message-ID: <436105.r3157340385@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105#pullrequestreview-3157340385
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: on behalf of lxterminal, and :+1: for the PR as a whole.

> Should we set gtk3 by default for all lxde derivations?

Maybe try and test if it works? This is likely a whole other PR.

> Should we move lxde.* to pkgs/by-name?

Gnome has largely already done so, and all the packages have the `lx` prefix anyway. Followup welcome :+1:

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
