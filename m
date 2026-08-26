From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Wed, 26 Aug 2026 16:45:21 +0000
Message-ID: <555814.c5428231949@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5428231949
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't seem like there's a standard in repo

bitwarden-cli / bitwarden-desktop
plex / plex-desktop
1password-cli/ 1password-gui

might be better to do -cli and -gui/desktop and just throw a warning?
