From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Fri, 24 Oct 2025 19:19:46 +0000
Message-ID: <446470.c3444580381@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3444580381
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my PR, I just removed the file, since ndonfris said this:
> Since the bundled build step is minifying and embedding wasm for tree-sitter into the outputted commonjs code, I removed those folders from git tracking.

I don't think we need logic here for it.
