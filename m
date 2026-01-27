From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM ignores hyprland-uwsm session and defaults to standard hyprland
Date: Tue, 27 Jan 2026 09:57:15 +0000
Message-ID: <484328.c3804220831@nixpkgs.nixlore.dev>
In-Reply-To: <484328@nixpkgs.nixlore.dev>
References: <484328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484328#issuecomment-3804220831
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/commit/9128dd3103ce1305cd8e2d4dde2f249608447b4c#commitcomment-175519051.

We need to get uwsm into GDM's path, then it will work.
