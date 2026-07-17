From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: 0.0.9 -> 0.1.1
Date: Fri, 17 Jul 2026 23:00:57 +0000
Message-ID: <543055.rc3606783957@nixpkgs.nixlore.dev>
In-Reply-To: <543055.patch.e71890899c8e@nixpkgs.nixlore.dev>
References: <543055@nixpkgs.nixlore.dev> <543055.patch.e71890899c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543055#discussion_r3606783957
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix

`src.rev` is a commit sha, so bumping the `version` doesn't update the source.
