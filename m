From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 19:09:54 +0000
Message-ID: <457521.rc2483854970@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483821830@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483821830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483854970
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Adding `emacsPackages` to CI sounds good!  Maybe `emacsPackages` can be added to CI via something similar `packages-ocnfig.nix`.  (Just saying.  I have not read the CI code and I do not think I have a say in CI things.)
