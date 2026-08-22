From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sat, 22 Aug 2026 18:37:54 +0000
Message-ID: <481112.c5381975885@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-5381975885
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hehongbo, thank you for the testing. I've raised a PR to add some more tests #542581. If you want to add a test for your xfs issue to nixos/tests/installer.nix, that'd be great!

Meanwhile, I remember you mentioned me about the XFS incompatibility issue I brought up earlier. Thanks for the invitation! But unfortunately I don't have the time or energy at the moment to implement and maintain an installer test for this. I'm happy that my testing helped identify the XFS issue, though, and that the GRUB update addresses it.
