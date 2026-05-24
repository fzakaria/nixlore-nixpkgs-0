From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex-remote-dbx: switch to pyproject
Date: Sun, 24 May 2026 12:15:15 +0000
Message-ID: <522850.rc3294438720@nixpkgs.nixlore.dev>
In-Reply-To: <522850.rc3288512254@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev> <522850.rc3288512254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850#discussion_r3294438720
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

@matthiasbeyer At time of writting, there is only 11 instance of `inherit (python3Packages` within `top-level/all-packages.nix`.
