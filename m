From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pernosco-submit: init at 0-unstable-2025-10-04
Date: Tue, 20 Jan 2026 12:26:22 +0000
Message-ID: <481859.c3772640161@nixpkgs.nixlore.dev>
In-Reply-To: <481859@nixpkgs.nixlore.dev>
References: <481859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481859#issuecomment-3772640161
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, I forgot to write `meta.platforms`. I don't know the python script's runnable platforms (maybe `["x86_64-linux", "aarch64-linux", "x86_64-linux", "aarch64-linux"]`). Where is the documents?

https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines
I see... It isn't needed to be appended the `meta.platforms`. OK.
