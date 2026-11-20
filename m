From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] never-idle: init at 0.2.4
Date: Fri, 20 Nov 2026 12:34:16 +0000
Message-ID: <590786.rc4642481028@nixpkgs.nixlore.dev>
In-Reply-To: <590786.patch.89c523b790c6@nixpkgs.nixlore.dev>
References: <590786@nixpkgs.nixlore.dev> <590786.patch.89c523b790c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590786#discussion_r4642481028
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/never-idle/package.nix b/pkgs/by-name/ne/never-idle/package.nix

Please consider adding `meta.platforms` for the supported platforms.
