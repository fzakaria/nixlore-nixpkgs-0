From: "TheZoq2" <TheZoq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.13.0 -> 0.16.0
Date: Sat, 24 Jan 2026 21:20:52 +0000
Message-ID: <483389.c3795526177@nixpkgs.nixlore.dev>
In-Reply-To: <483389@nixpkgs.nixlore.dev>
References: <483389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483389#issuecomment-3795526177
X-GitHub-Login: TheZoq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `--exclude` of that is absolutely fine. The spade-surfer-plugin crate is only used as a wasm binary that gets loaded by Surfer.
