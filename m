From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-compat: backport updates up to 25.8.1
Date: Wed, 19 Nov 2025 21:53:05 +0000
Message-ID: <463085.c3554774786@nixpkgs.nixlore.dev>
In-Reply-To: <463085@nixpkgs.nixlore.dev>
References: <463085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463085#issuecomment-3554774786
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As 25.8.2 seems to require an additional dependency version bump, 25.8.1 is the path of least resistance.

In future version bumps additional tests are needed as dependencies seem to be specified with rather tight version pins.
