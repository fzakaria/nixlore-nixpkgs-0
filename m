From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/toxvpn: run as non-root, nixos/tests/toxvpn: init
Date: Sun, 01 Nov 2026 06:54:44 +0000
Message-ID: <555867.c6554661314@nixpkgs.nixlore.dev>
In-Reply-To: <555867@nixpkgs.nixlore.dev>
References: <555867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555867#issuecomment-6554661314
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when launched with a nixos vm, it is able to connect to another toxvpn node outside the vm, so things appear to be working

the remaining issues are just general data rot, i need to bump the bootstrap peer list again on my end and file an update PR
