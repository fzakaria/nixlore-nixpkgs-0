From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: remove unnecessary dependency of cosmic-session.target on xdg-desktop-autostart.target
Date: Tue, 12 May 2026 16:32:12 +0000
Message-ID: <519447.c4432664627@nixpkgs.nixlore.dev>
In-Reply-To: <519447@nixpkgs.nixlore.dev>
References: <519447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519447#issuecomment-4432664627
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's hold off on merging this for a day or two until we have either the cosmic-osd fix in as a backport or as a release. Then merge the nixosTest refactor and then this one.
