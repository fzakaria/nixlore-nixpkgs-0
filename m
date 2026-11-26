From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: now using newly added qt mirrors
Date: Thu, 26 Nov 2026 19:36:08 +0000
Message-ID: <587163.c7201765968@nixpkgs.nixlore.dev>
In-Reply-To: <587163@nixpkgs.nixlore.dev>
References: <587163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587163#issuecomment-7201765968
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtwebengine` is in `qt6` (which `kdePackages` is a superset of but probably shouldn't be), `qtinstaller` is in `libsForQt5`, and `pyside2` is in `python3Packages`.
