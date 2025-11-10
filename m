From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Mon, 10 Nov 2025 09:03:19 +0000
Message-ID: <458868.r3441746091@nixpkgs.nixlore.dev>
In-Reply-To: <458868@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#pullrequestreview-3441746091
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay lets get this in. Some things that need to be addressed:

I'd prefer the module option to be a list.

Also please change your commit messages to follow [our commit message guidelines](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions)
