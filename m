From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Fri, 24 Oct 2025 19:24:24 +0000
Message-ID: <446470.c3444608531@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3444608531
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sidenote @ndonfris: is there a way to stop the build time from being injected into the package for the `info` subcommand? As it stands, the package is currently non-reproducible because of this. Perhaps there's a nixy way to prevent this, but I don't know it.
