From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.zenburn: wrong licence
Date: Sun, 10 May 2026 13:55:33 +0000
Message-ID: <516769.c4415459017@nixpkgs.nixlore.dev>
In-Reply-To: <516769@nixpkgs.nixlore.dev>
References: <516769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516769#issuecomment-4415459017
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affect bunch of plugins (e.g. `vimproc-vim`, `vim-ruby`, `vim-clojure-highlight`, `typescript-vim`, ...) that previously were omitting `license` instead of assuming "unfree".
