From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-store-veritysetup-generator: 1.0.1 -> 1.1.0
Date: Fri, 11 Sep 2026 09:15:10 +0000
Message-ID: <561977.c5632257733@nixpkgs.nixlore.dev>
In-Reply-To: <561977@nixpkgs.nixlore.dev>
References: <561977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561977#issuecomment-5632257733
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur  BTW, in one project I use a fork of this generator, https://github.com/tiiuae/ghaf-nix-store-veritysetup-generator/
It uses LVM volumes, instead of partitions UUIDs. May be you would like to adopt some ideas from here.
Also would like to know, if any breaking changes in 1.1.0 (I would like to port my changes to new release as well)
