From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ibus march, mtune
Date: Thu, 19 Feb 2026 13:15:51 +0000
Message-ID: <474411.c3927238350@nixpkgs.nixlore.dev>
In-Reply-To: <474411@nixpkgs.nixlore.dev>
References: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411#issuecomment-3927238350
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I haven't seen this issue ever since I added `enableParallelInstalling = false;` to the derivation in my local Nix repo.
