From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles: remove hardened
Date: Thu, 19 Mar 2026 04:32:12 +0000
Message-ID: <501199.rc2957799612@nixpkgs.nixlore.dev>
In-Reply-To: <501199.patch.18a45284a2bd@nixpkgs.nixlore.dev>
References: <501199@nixpkgs.nixlore.dev> <501199.patch.18a45284a2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501199#discussion_r2957799612
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -1680,9 +1680,6 @@
>    "sec-profile-graphical": [
>      "index.html#sec-profile-graphical"
>    ],
> -  "sec-profile-hardened": [
> -    "index.html#sec-profile-hardened"
> -  ],

Let's have an anchor on the release notes entry and have this element moved into its list.

[Similar](https://github.com/NixOS/nixpkgs/pull/417025/changes#diff-8e9034e569678f9c67bf82087ff7dced3b18de5491707988a43fb8979a82794f)
