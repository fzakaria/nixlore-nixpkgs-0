From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: now using newly added qt mirrors
Date: Thu, 12 Nov 2026 12:25:29 +0000
Message-ID: <587163.c6823551690@nixpkgs.nixlore.dev>
In-Reply-To: <587163@nixpkgs.nixlore.dev>
References: <587163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587163#issuecomment-6823551690
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, download.qt.io should redirect to a mirror already?

For me it just refuses the connection. When I turn on a VPN it successfully connects, but doesn't seem to redirect anywhere. It also doesn't contain sources for some Qt5 apps which are still in nixpkgs, like `qtinstaller`
