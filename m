From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: 2.51.1 -> 2.52.0
Date: Fri, 21 Nov 2025 23:21:42 +0000
Message-ID: <463861.rc2551196503@nixpkgs.nixlore.dev>
In-Reply-To: <463861.patch.7e76aa29f9c4@nixpkgs.nixlore.dev>
References: <463861@nixpkgs.nixlore.dev> <463861.patch.7e76aa29f9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463861#discussion_r2551196503
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix

Also depends on `vllm[audio]`, `meson` and `pybind11`
