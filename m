From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Mon, 19 Jan 2026 00:38:24 +0000
Message-ID: <432111.c3765957680@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#issuecomment-3765957680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lack of this functionality has been bugging me for a long time. Can we get is on the road, please?

What lack of functionality? You can always define `environment.sessionVariables` with the appropriate envs and values. This is just a convenience module and not enabling anything new or anything that was not possible before.

> Very important PR being overlooked for no apparent reason.

I must disagree here. There are many PRs right now that are more important.
