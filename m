From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dbus: fix
Date: Tue, 24 Feb 2026 20:06:23 +0000
Message-ID: <493766.c3954442056@nixpkgs.nixlore.dev>
In-Reply-To: <493766@nixpkgs.nixlore.dev>
References: <493766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493766#issuecomment-3954442056
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sigh, my bad, forgot `env.foo = ""` isn't a no-op at the last minute.
