From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Fri, 10 Oct 2025 20:42:29 +0000
Message-ID: <431117.c3392259567@nixpkgs.nixlore.dev>
In-Reply-To: <431117@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#issuecomment-3392259567
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe using `$(which wine)` and `$(which wineserver)` is better?
