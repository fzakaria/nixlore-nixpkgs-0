From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 2.1.0 -> 2.1.1
Date: Sun, 05 Jul 2026 16:41:31 +0000
Message-ID: <538375.c4886773724@nixpkgs.nixlore.dev>
In-Reply-To: <538375@nixpkgs.nixlore.dev>
References: <538375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538375#issuecomment-4886773724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the Darwin failure of `syncthingtray`, it is due to a dependency:

https://hydra.nixos.org/build/333141450
