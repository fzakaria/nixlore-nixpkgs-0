From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reqable: add wrapGAppsHook3 to fix GSettings runtime error
Date: Wed, 11 Feb 2026 17:06:15 +0000
Message-ID: <484793.r3786125522@nixpkgs.nixlore.dev>
In-Reply-To: <484793@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793#pullrequestreview-3786125522
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please remove makeBinaryWrapper from deps and nativeBuildInputs as we dont use it, and apply suggested change for preFixup.

That's all, thanks for your contribution :)
