From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_22.llvm: skip empty environment test on darwin
Date: Tue, 17 Mar 2026 10:49:16 +0000
Message-ID: <487407.c4074047201@nixpkgs.nixlore.dev>
In-Reply-To: <487407@nixpkgs.nixlore.dev>
References: <487407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487407#issuecomment-4074047201
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@palfrey it's included in #497493 but that is currently blocked by darwin builder disk capacity according to the staging matrix room
