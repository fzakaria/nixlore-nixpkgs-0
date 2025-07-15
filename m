From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix broken symlinks
Date: Tue, 15 Jul 2025 09:17:48 +0000
Message-ID: <425299.c3072844432@nixpkgs.nixlore.dev>
In-Reply-To: <425299@nixpkgs.nixlore.dev>
References: <425299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425299#issuecomment-3072844432
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I like the Bash style of handling regexps, but moot point until this needs to be changed or stdenv dependency on Bash starts looking fixable, and neither sounds plausible in short term.
