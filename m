From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Wed, 27 May 2026 14:52:44 +0000
Message-ID: <524851.c4555687172@nixpkgs.nixlore.dev>
In-Reply-To: <524851@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#issuecomment-4555687172
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> last commit is 2 years old. Is there any word from the maintainer mentioning he wanted to archive/support a fork ?

@teto, nothing explicit that I can find, the author is still active on Github but has not been maintaining `diffview.nvim` for 2 years.
See the relevant issue https://github.com/sindrets/diffview.nvim/issues/605 :
> \<dlyongemallo> I literally just forked this repo and then applied every open PR and suggested fix in open issues. I then had to apply some fixes of my own on top, because of conflicts between the different fixes or they were incomplete or introduced new issues.

`awesome-neovim` [has already switched to that fork](https://github.com/rockerBOO/awesome-neovim/issues/2273) :
> \<DrKJeff16> the original author is indeed not paying attention to their repository, which is increasingly becoming more and more unstable.
