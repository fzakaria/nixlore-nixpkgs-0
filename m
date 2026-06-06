From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mini-input: init at 0-unstable-2026-06-06
Date: Sat, 06 Jun 2026 23:45:23 +0000
Message-ID: <528973.c4640810441@nixpkgs.nixlore.dev>
In-Reply-To: <528973@nixpkgs.nixlore.dev>
References: <528973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528973#issuecomment-4640810441
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While autogenerating this plugin, the `vim-plugins-updater` fixed a few issues from #528312 (uses `sha256` instead of `hash`, missing `meta.license`, wrong `vim-plugin-names` order).

I did not include those fixes in this PR, should anything be done about it?
