From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmc: init at 9.1.2
Date: Wed, 03 Jun 2026 15:02:59 +0000
Message-ID: <515133.c4613771207@nixpkgs.nixlore.dev>
In-Reply-To: <515133@nixpkgs.nixlore.dev>
References: <515133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515133#issuecomment-4613771207
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be able to have more of a look at this tomorrow, but any particular reason you are downloading the precomliled binaries instead of using the source code from github and the `./build.sh` script it has?

Edit: [`maven.buildMavenPackage`](https://nixos.org/manual/nixpkgs/stable/#maven-buildmavenpackage) may also work.
