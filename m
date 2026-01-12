From: "neko-kai" <neko-kai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add pygobject3 and dbus-python to keyd-application-mapper script dependencies
Date: Mon, 12 Jan 2026 16:59:33 +0000
Message-ID: <478140.c3739549965@nixpkgs.nixlore.dev>
In-Reply-To: <478140@nixpkgs.nixlore.dev>
References: <478140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478140#issuecomment-3739549965
X-GitHub-Login: neko-kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alfarelcynthesis Do you mean the package or the app itself? I can look after the package, although I hobe it's probably mature at this stage after all latest changes and keyd itself is unlikely to change much either. As for the app itself, I have, since submitting the PR, generated an application-aware switcher for kanata for GNOME/KDE, as it only had it for sway, and will be publishing that shortly, kanata has been less buggy IME and I've switched to it instead of keyd.

EDIT: kanata-switcher published at https://github.com/7mind/kanata-switcher
