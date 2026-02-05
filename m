From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.huggingface-hub: 1.3.4 -> 1.4.0; python3Packages.transformers: 5.0.0 -> 5.1.0
Date: Thu, 05 Feb 2026 22:08:21 +0000
Message-ID: <487362.rc2771365430@nixpkgs.nixlore.dev>
In-Reply-To: <487362.patch.e3ee256efe0c@nixpkgs.nixlore.dev>
References: <487362@nixpkgs.nixlore.dev> <487362.patch.e3ee256efe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487362#discussion_r2771365430
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix

Some of the optional dependencies has been renamed/changes, e.g. `hub-kernels -> kernels`
