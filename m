From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Mon, 27 Apr 2026 14:09:14 +0000
Message-ID: <513691.c4327647178@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4327647178
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining failures: minitube isn't compatible with latest libmpv, distroav fails to download some proprietary blob, osmscout-server can't find a dependency, pure-maps depends on maplibre-gl-qt5, which is known broken, qelectrotech is a complete dumpster fire and should probably just go.
