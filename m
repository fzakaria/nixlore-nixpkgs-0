From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex-remote-dbx: switch to pyproject
Date: Sat, 23 May 2026 09:59:45 +0000
Message-ID: <522850.rc3292555646@nixpkgs.nixlore.dev>
In-Reply-To: <522850.rc3288512254@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev> <522850.rc3288512254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850#discussion_r3292555646
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

hoh... I just annotated the exact opposite on the new revision... :laughing: 

@Sigmanificient why the move to use `python3Packages`, wouldn't that keep users of this package from overwriting the dependencies? :thinking:
