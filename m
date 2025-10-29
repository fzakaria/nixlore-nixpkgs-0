From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Wed, 29 Oct 2025 09:54:22 +0000
Message-ID: <456211.c3460656502@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#issuecomment-3460656502
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Do we still need cosmic-settings in other COSMIC apps then?
>
> Likely not for most. Would be good to figure that out.

Maybe it would be preferable to remove it then?  Then we don't need splicing hacks.
