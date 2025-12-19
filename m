From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: drop archived plugins
Date: Fri, 19 Dec 2025 10:47:37 +0000
Message-ID: <472206.c3674576164@nixpkgs.nixlore.dev>
In-Reply-To: <472206@nixpkgs.nixlore.dev>
References: <472206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472206#issuecomment-3674576164
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to remove them from generated.nix, but I suppose it doesn't matter, because the next vimPlugins update will remove them anyway.
