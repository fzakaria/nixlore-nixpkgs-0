From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: ignore pnpm-lock.yaml
Date: Wed, 18 Nov 2026 08:53:09 +0000
Message-ID: <584550.c6973713944@nixpkgs.nixlore.dev>
In-Reply-To: <584550@nixpkgs.nixlore.dev>
References: <584550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584550#issuecomment-6973713944
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this didn't quite work :/

I guess the `include` attribute for `yamlfmt` takes precedence?
