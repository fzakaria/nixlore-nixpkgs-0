From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Mon, 25 Aug 2025 21:17:22 +0000
Message-ID: <435067.c3221776465@nixpkgs.nixlore.dev>
In-Reply-To: <435067@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#issuecomment-3221776465
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fcitx5-with-addons` is pulling the chinese thing, ~~which will be a channel blocker~~.... I propose https://github.com/NixOS/nixpkgs/pull/436892 as a temporary fix until we have migrated fcitx5 to use qt6.
