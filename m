From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Mon, 08 Dec 2025 14:49:16 +0000
Message-ID: <468779.c3627290528@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3627290528
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be a breaking change (if built with `--check` to check the FOD) for out-of-tree users, correct?
