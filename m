From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Tue, 27 Jan 2026 15:52:15 +0000
Message-ID: <479289.rc2732688013@nixpkgs.nixlore.dev>
In-Reply-To: <479289.patch.548e5bd535ab@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.patch.548e5bd535ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2732688013
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix

Can we somehow save a use of selectSystem with something like https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/qq/qq/sources.nix?
