From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Tue, 24 Mar 2026 08:36:15 +0000
Message-ID: <477049.c4116348551@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-4116348551
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to postpone this to after the 26.05 branch-off.

If you can't run all the tests locally, try to ask the infra team to set up a hydra jobset for this PR; if there aren't major failures then make an [announcement](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) and merge this.
