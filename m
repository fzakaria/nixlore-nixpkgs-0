From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obstore: init at 0.9.1
Date: Mon, 09 Mar 2026 12:25:04 +0000
Message-ID: <450944.rc2905107956@nixpkgs.nixlore.dev>
In-Reply-To: <450944.rc2902751782@nixpkgs.nixlore.dev>
References: <450944@nixpkgs.nixlore.dev> <450944.rc2902751782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450944#discussion_r2905107956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obstore/update-object_store-dep.patch b/pkgs/development/python-modules/obstore/update-object_store-dep.patch

When I was trying to build `obstore`, I couldn't get `fetchCargoVendor` to work. 
My bad for not having tried once again after my latest changes. Thanks for the PR.
