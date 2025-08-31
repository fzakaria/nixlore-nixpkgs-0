From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove packages with ehmry as upstream maintainer
Date: Sun, 31 Aug 2025 13:21:01 +0000
Message-ID: <438880.r3171622877@nixpkgs.nixlore.dev>
In-Reply-To: <438880@nixpkgs.nixlore.dev>
References: <438880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438880#pullrequestreview-3171622877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't understand the reasoning for removal, yet. I don't have the details, but it doesn't seem to me like the user is banned from GitHub in general, I can still access their repos. If they're banned from NixOS, then that doesn't seem like an argument for removal of these packages - the big majority of upstream maintainers are not involved in NixOS / Nixpkgs.

Can the upstream sources not be trusted anymore? Have they been archived and declared dead? Are the packages unmaintained in Nixpkgs?

Any of these could be reasons, we should clarify this.

Also, removal needs aliases.
