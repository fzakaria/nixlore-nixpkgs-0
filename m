From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rWrapper: makeWrapper too slow for many packages
Date: Tue, 10 Mar 2026 10:52:36 +0000
Message-ID: <497990.c4030499532@nixpkgs.nixlore.dev>
In-Reply-To: <497990@nixpkgs.nixlore.dev>
References: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990#issuecomment-4030499532
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to test this I asked chatgpt to rewrite this config as a default.nix, and starting the shell is very quick, nowhere near 15 seconds (on darwin)
