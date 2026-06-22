From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mujoco: simplify preConfigure phase
Date: Mon, 22 Jun 2026 22:57:51 +0000
Message-ID: <534300.rc3455962482@nixpkgs.nixlore.dev>
In-Reply-To: <534300.rc3455067661@nixpkgs.nixlore.dev>
References: <534300@nixpkgs.nixlore.dev> <534300.rc3455067661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534300#discussion_r3455962482
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix

Well, we do use non-system `eigen3, lodepng, abseil`. How did you want to rephrase the comment?
Feel free to give feedback on https://github.com/NixOS/nixpkgs/pull/524932.
