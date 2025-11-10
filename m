From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.2 -> 21.1.7
Date: Mon, 10 Nov 2025 18:13:01 +0000
Message-ID: <459683.c3513253155@nixpkgs.nixlore.dev>
In-Reply-To: <459683@nixpkgs.nixlore.dev>
References: <459683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459683#issuecomment-3513253155
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably confirm it's fine for Darwin too, right?

Yes, we should check updates failure wouldn't cause a channel blocker since LLVM is so widely used.
