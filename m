From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Tue, 08 Dec 2026 16:01:13 +0000
Message-ID: <86226.rc4843635159@nixpkgs.nixlore.dev>
In-Reply-To: <86226.rc4818790500@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.rc4818790500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r4843635159
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix

Added, `getExe` is not applicable, has to use `getExe'`.
