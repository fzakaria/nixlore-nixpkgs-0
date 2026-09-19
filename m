From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud35: init at 35.0.0
Date: Sat, 19 Sep 2026 18:27:57 +0000
Message-ID: <564265.rc4054213544@nixpkgs.nixlore.dev>
In-Reply-To: <564265.rc4053368450@nixpkgs.nixlore.dev>
References: <564265@nixpkgs.nixlore.dev> <564265.rc4053368450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564265#discussion_r4054213544
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix

This diff makes no sense anyways, `php84.php85` doesn't exist, the default in there is an attr-path represented as list.
