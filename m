From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: set meta.mainProgram on Linux
Date: Sat, 05 Dec 2026 00:13:52 +0000
Message-ID: <590488.c7428019136@nixpkgs.nixlore.dev>
In-Reply-To: <590488@nixpkgs.nixlore.dev>
References: <590488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590488#issuecomment-7428019136
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, mkDerivation now sets `env.NIX_MAIN_PROGRAM` :thinking:
