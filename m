From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: niri
Date: Sun, 26 Jul 2026 14:54:35 +0000
Message-ID: <545976.c5084010323@nixpkgs.nixlore.dev>
In-Reply-To: <545976@nixpkgs.nixlore.dev>
References: <545976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545976#issuecomment-5084010323
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by https://github.com/NixOS/nixpkgs/pull/545480. maybe need to init a `libdisplay-info_0_3`, like we currently have `libdisplay-info_0_2`.
