From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uwotm8: init at 0.1.6
Date: Tue, 13 Jan 2026 16:54:41 +0000
Message-ID: <479656.rc2687267615@nixpkgs.nixlore.dev>
In-Reply-To: <479656.patch.548f500ea8a9@nixpkgs.nixlore.dev>
References: <479656@nixpkgs.nixlore.dev> <479656.patch.548f500ea8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479656#discussion_r2687267615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uwotm8/default.nix b/pkgs/development/python-modules/uwotm8/default.nix

add `pytestCheckHook` and `versionCheckHook`
