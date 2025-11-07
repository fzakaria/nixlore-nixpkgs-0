From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:26:28 +0000
Message-ID: <459543.c3504473836@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3504473836
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

If you read the PR description, you'd see why

> This describes what type of package a derivation is

To note as well, this is a part of the efforts to improving nixpkgs to make SBOMs better. See the Discourse post from yesterday, https://discourse.nixos.org/t/forming-the-nixpkgs-sbom-team/71831. There's also a pad, https://pad.lassul.us/WH664m-UQXOmJUwP1oqVgQ#, which describes a lot of the motivation and why we need this stuff.
