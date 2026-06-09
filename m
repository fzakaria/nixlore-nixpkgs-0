From: "Boelensman1" <Boelensman1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Tue, 09 Jun 2026 15:05:08 +0000
Message-ID: <525627.c4661128908@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4661128908
X-GitHub-Login: Boelensman1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same warnings, but am running just a regular pnpm i.

nix 2.34.7+1
pnpm 11.5.2
node v24.15.0
