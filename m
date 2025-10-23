From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Thu, 23 Oct 2025 13:26:44 +0000
Message-ID: <444808.rc2455134681@nixpkgs.nixlore.dev>
In-Reply-To: <444808.patch.370e97de6cd5@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev> <444808.patch.370e97de6cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#discussion_r2455134681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

Usually we put the package in such cases into pythonPackages and then create an alias in top-level.
