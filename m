From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.17.1 -> 0.18.0
Date: Thu, 18 Dec 2025 09:42:24 +0000
Message-ID: <471935.c3669374186@nixpkgs.nixlore.dev>
In-Reply-To: <471935@nixpkgs.nixlore.dev>
References: <471935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471935#issuecomment-3669374186
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Think this should work, but there's two changes we've made in the repo derivation that should be reflected here:
> 
>     * `wrapGAppsHook3` --> `wrapGAppsHook4`
> 
>     * `dbus` should be included as an explicit build input

Thank you!
