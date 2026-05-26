From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.filemention-nvim: init at 0-unstable-2026-05-21
Date: Tue, 26 May 2026 16:21:19 +0000
Message-ID: <524494.c4546130226@nixpkgs.nixlore.dev>
In-Reply-To: <524494@nixpkgs.nixlore.dev>
References: <524494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524494#issuecomment-4546130226
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are optional deps for this one nvim cmp or blink so how can we do this

In nixpkgs, we don't install optional dependencies, as it is hard to uninstall them, so this PR is good as it is now
