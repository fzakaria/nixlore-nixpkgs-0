From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: Build Failures
Date: Sat, 15 Nov 2025 21:36:15 +0000
Message-ID: <461961.c3536924475@nixpkgs.nixlore.dev>
In-Reply-To: <461961@nixpkgs.nixlore.dev>
References: <461961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461961#issuecomment-3536924475
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build `mongodb-7_0` on:
- nixos-unstable c5ae371
-- «derivation /nix/store/sxp0d3vjb3rs5q6v56ymlri0bfffnypx-mongodb-7.0.25.drv»
- nixos-25.05 3acb677;
-- «derivation /nix/store/dhdzkrjx90f1pg9rrcyx6s8dcsxfj214-mongodb-7.0.25.drv»

Did this build before but now fails for you?
