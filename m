From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Mon, 17 Nov 2025 07:48:59 +0000
Message-ID: <460039.rc2533035505@nixpkgs.nixlore.dev>
In-Reply-To: <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2533035505
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netvisor.nix b/nixos/modules/services/monitoring/netvisor.nix
> @@ -0,0 +1,297 @@
> +{

Just a reminder to add this to `module-list.nix`
