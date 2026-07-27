From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Mon, 27 Jul 2026 09:11:34 +0000
Message-ID: <530282.rc3655808573@nixpkgs.nixlore.dev>
In-Reply-To: <530282.r4785408799@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev> <530282.r4785408799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#discussion_r3655808573
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-classic/vimrc b/pkgs/by-name/vi/vim-classic/vimrc
> @@ -0,0 +1,40 @@
> +" Inspired from the Arch Linux global vimrc - setting only a few sane defaults.

I don't think we should be opinionated on this and provide a stock Vim.
