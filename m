From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] journald-notify-nu: init at 0.1.0
Date: Tue, 29 Jul 2025 15:03:13 +0000
Message-ID: <429102.c3132952797@nixpkgs.nixlore.dev>
In-Reply-To: <429102@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102#issuecomment-3132952797
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wvhulle Instead of using claude for a nix package, I recommend using [`nix-init`](https://github.com/nix-community/nix-init) to generate a package definition. It uses good practices and generally gets you very close if your project isn't very complicated. Since this is your first contribution, I'd also recommend that you limit scope to just the package at first, the NixOS module can come later.

Oh thanks that was indeed what I was looking for! In the past I spent a relatively high amount of the development time to packaging so I thought the LLMs could help with that but I'll try to use your suggestion. Thanks a lot!
