From: "vanrein" <vanrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Fri, 03 Jul 2026 11:26:59 +0000
Message-ID: <536717.c4875661702@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#issuecomment-4875661702
X-GitHub-Login: vanrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local building worked.  I do agree however that it's more elegant to have a small test suite in the program to test the build outputs.  It happens to be a kind guesture towards Nix to be able to test its rather special build system.

I'll need a few test dependencies for that, notably programs.
