From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] xencelabs: init at 1.3.4-26
Date: Wed, 11 Mar 2026 02:37:10 +0000
Message-ID: <498693.rc2915516248@nixpkgs.nixlore.dev>
In-Reply-To: <498693.patch.869432141104@nixpkgs.nixlore.dev>
References: <498693@nixpkgs.nixlore.dev> <498693.patch.869432141104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498693#discussion_r2915516248
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Please split the addition of yourself as a maintainer into a separate commit that is the first one you make.

The commit message format should be `maintainers: add <handle>`, where  `<handle>` is your handle.

See https://github.com/NixOS/nixpkgs/blob/9687731fb44387256d16668be8ed0c08a8a495a4/pkgs/README.md?plain=1#L147
