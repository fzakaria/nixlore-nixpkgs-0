From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scrutiny: harden systemd service
Date: Sat, 21 Feb 2026 13:01:07 +0000
Message-ID: <490630.rc2836165096@nixpkgs.nixlore.dev>
In-Reply-To: <490630.rc2835932593@nixpkgs.nixlore.dev>
References: <490630@nixpkgs.nixlore.dev> <490630.rc2835932593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490630#discussion_r2836165096
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix

I only focused on the main service being exposed for now, and for things that I tested. I prefer to address other services or additional settings in follow-up PRs.
