From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.24.4 -> 1.26.0
Date: Mon, 25 May 2026 19:44:39 +0000
Message-ID: <523244.rc3299725509@nixpkgs.nixlore.dev>
In-Reply-To: <523244.patch.8ff48535c7ae@nixpkgs.nixlore.dev>
References: <523244@nixpkgs.nixlore.dev> <523244.patch.8ff48535c7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523244#discussion_r3299725509
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix

Do we need to set `Python_NumPy_INCLUDE_DIR`  here as in #450107?
