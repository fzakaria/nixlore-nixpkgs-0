From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pantheon: desktop crashed while doing nixos-rebuild
Date: Thu, 17 Sep 2026 18:43:18 +0000
Message-ID: <556736.c5719486095@nixpkgs.nixlore.dev>
In-Reply-To: <556736@nixpkgs.nixlore.dev>
References: <556736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556736#issuecomment-5719486095
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be https://github.com/NixOS/nixpkgs/pull/507588. We saw a similar issue on GNOME (fix is https://github.com/NixOS/nixpkgs/pull/536457) and niri (fix is https://github.com/NixOS/nixpkgs/pull/519740).
