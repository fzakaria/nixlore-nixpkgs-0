From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lychee: 0.23.0 -> 0.24.1
Date: Mon, 11 May 2026 08:03:13 +0000
Message-ID: <514684.c4418658960@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684#issuecomment-4418658960
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thank you very much! The changes are great.

Ah I see with bash it completions seem to work. With zsh (`nix-shell -I nixpkgs=. -p lychee --command zsh`) it doesn't seem to be working out the box. But maybe invoking zsh like that doesn't make sense.
