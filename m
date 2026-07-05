From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Sun, 05 Jul 2026 20:25:43 +0000
Message-ID: <460459.rc3525580495@nixpkgs.nixlore.dev>
In-Reply-To: <460459.rc3455911988@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.rc3455911988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r3525580495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix

No, the module name is independent. The project name in the metadata (same as on PyPI) is what matters. Please don't disable the check. Fix it properly.
