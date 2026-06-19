From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.2.8 -> 7.2.10
Date: Fri, 19 Jun 2026 04:35:58 +0000
Message-ID: <533091.rc3440264787@nixpkgs.nixlore.dev>
In-Reply-To: <533091.patch.4be2a4fdb58e@nixpkgs.nixlore.dev>
References: <533091@nixpkgs.nixlore.dev> <533091.patch.4be2a4fdb58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533091#discussion_r3440264787
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix

The following commit should be reverted in this PR as it is no longer needed: https://github.com/NixOS/nixpkgs/pull/512148/changes/35f917effbe041fc458141518b14d07674939e30
