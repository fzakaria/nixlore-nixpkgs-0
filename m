From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] yaziPlugins: detect updates by directory; update
Date: Wed, 09 Sep 2026 03:15:54 +0000
Message-ID: <560797.c5595221565@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797#issuecomment-5595221565
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://yazi-rs.github.io/docs/plugins/overview, `README.md` and `LICENSE` are also part of the plugin. However, it appears that nothing actually uses them, so I think either option would be fine.
