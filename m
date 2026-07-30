From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fail2ban-ui: init at 1.4.9, add module
Date: Thu, 30 Jul 2026 05:00:10 +0000
Message-ID: <504161.rc3680116885@nixpkgs.nixlore.dev>
In-Reply-To: <504161.patch.5ea149cb40c7@nixpkgs.nixlore.dev>
References: <504161@nixpkgs.nixlore.dev> <504161.patch.5ea149cb40c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504161#discussion_r3680116885
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban-ui.nix b/nixos/modules/services/security/fail2ban-ui.nix
> @@ -0,0 +1,133 @@
> +{

Please remember to add to `nixos/modules/module-list.nix`
