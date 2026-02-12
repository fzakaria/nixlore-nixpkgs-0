From: "Sped0n" <Sped0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Thu, 12 Feb 2026 10:08:54 +0000
Message-ID: <480935.rc2797945636@nixpkgs.nixlore.dev>
In-Reply-To: <480935.rc2797760237@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev> <480935.rc2797760237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#discussion_r2797945636
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix

yeah after some trial and error, i filtered out tests that require a network connection (9 out of 30)

my bad for being too lazy(
