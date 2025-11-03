From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Mon, 03 Nov 2025 09:58:52 +0000
Message-ID: <455207.c3479719195@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3479719195
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `...etc.request-key.conf.text` instead of `.source` and separate file. Now its content can even be extended by another module.

This seems to be a pragmatic solution.
Will you collapse the three commits into one?
