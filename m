From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 1.0.2 -> 1.1.0
Date: Tue, 02 Dec 2025 12:22:38 +0000
Message-ID: <460655.rc2580943376@nixpkgs.nixlore.dev>
In-Reply-To: <460655.rc2580846281@nixpkgs.nixlore.dev>
References: <460655@nixpkgs.nixlore.dev> <460655.rc2580846281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460655#discussion_r2580943376
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix

I injected the path to `udevadm` with `substitueInPlace`.
