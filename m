From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 16:34:05 +0000
Message-ID: <456702.c3462610572@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3462610572
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working version at https://github.com/schromp/deadlock-mod-manager-flake

The important bit was wrapping the executable with 1 dependency


Also my derivation seems a little simpler


EDIT: feel free to yoink some stuff but i would appreciate if we could add me as a maintainer aswell
