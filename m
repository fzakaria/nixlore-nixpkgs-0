From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kguiaddons: fix darwin build
Date: Tue, 29 Jul 2025 18:21:33 +0000
Message-ID: <429372.c3133579259@nixpkgs.nixlore.dev>
In-Reply-To: <429372@nixpkgs.nixlore.dev>
References: <429372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429372#issuecomment-3133579259
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdbg` builds on Linux and doesn't support Qt 6 yet (see https://github.com/j6t/kdbg/issues/51), so probably not...
