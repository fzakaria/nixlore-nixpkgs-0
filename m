From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: fix variable substitution in bash
Date: Mon, 03 Nov 2025 17:11:38 +0000
Message-ID: <458156.c3481619635@nixpkgs.nixlore.dev>
In-Reply-To: <458156@nixpkgs.nixlore.dev>
References: <458156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458156#issuecomment-3481619635
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man, I wish there were a good way to get a sense of the rebuild need for FODs. These changes LGTM but I want to do a rebuild (with `--check`) on the FODs that were produced. https://fzakaria.com/2025/10/29/nix-derivation-madness
