From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: add `shouldCheck` escape hatch to mkPackage
Date: Mon, 22 Jun 2026 02:49:14 +0000
Message-ID: <534016.c4764267866@nixpkgs.nixlore.dev>
In-Reply-To: <534016@nixpkgs.nixlore.dev>
References: <534016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534016#issuecomment-4764267866
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If switching to `doChecks = !stdenv.targetPlatform.isOpenBSD` is preferred, that's not an issue.

I believe that is preferable.


> is there a place to discuss larger changes to the LLVM parts of nixpkgs

Matrix: https://matrix.to/#/#stdenv:nixos.org or https://matrix.to/#/!kxOJEqURGkuOHTRRQB:matrix.org?via=nixos.org&via=matrix.org&via=catgirl.cloud
