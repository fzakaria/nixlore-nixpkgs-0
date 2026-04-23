From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update radicle domains
Date: Thu, 23 Apr 2026 15:57:12 +0000
Message-ID: <512757.rc3132107635@nixpkgs.nixlore.dev>
In-Reply-To: <512757.rc3131929760@nixpkgs.nixlore.dev>
References: <512757@nixpkgs.nixlore.dev> <512757.rc3131929760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512757#discussion_r3132107635
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml

Yeah it'll need to be updated upstream. Until it hits typst/packages the Nixpkgs package will pull the old url.
