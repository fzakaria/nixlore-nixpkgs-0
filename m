From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Wed, 13 Aug 2025 20:39:33 +0000
Message-ID: <427538.c3185697168@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3185697168
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinidoge @NickCao Do you have any decision on that topic? Should I reduce my PR, or should we keep the out-of-the-box unix socket support for all postgresql-jdbc consumers and keycloak.

I'd say let's leave the out-of-the-box unix socket support for later.
