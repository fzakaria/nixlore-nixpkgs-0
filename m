From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-client: failing to launch on with missing symbols from `libdecor`
Date: Wed, 08 Apr 2026 18:23:59 +0000
Message-ID: <507967.c4208525618@nixpkgs.nixlore.dev>
In-Reply-To: <507967@nixpkgs.nixlore.dev>
References: <507967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507967#issuecomment-4208525618
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we may need to bump it to the latest version. Version in unstable is 1.6.4 when the latest tagged release is [1.7.3](https://github.com/minecraft-linux/mcpelauncher-manifest/releases/tag/v1.7.3-qt6). Hopefully that should fix the problem.
