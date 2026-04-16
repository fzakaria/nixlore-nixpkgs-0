From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Thu, 16 Apr 2026 02:00:12 +0000
Message-ID: <509652.rc3090357759@nixpkgs.nixlore.dev>
In-Reply-To: <509652.patch.35ee7c6c641b@nixpkgs.nixlore.dev>
References: <509652@nixpkgs.nixlore.dev> <509652.patch.35ee7c6c641b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652#discussion_r3090357759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ik/ikiwiki-full/package.nix b/pkgs/by-name/ik/ikiwiki-full/package.nix

Let's keep this inside `all-packages.nix` as well.
