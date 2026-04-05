From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by dup'ing `stdout` and `stderr`
Date: Sun, 05 Apr 2026 08:48:41 +0000
Message-ID: <506745.c4188552272@nixpkgs.nixlore.dev>
In-Reply-To: <506745@nixpkgs.nixlore.dev>
References: <506745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506745#issuecomment-4188552272
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~wait #506897 is even simpler~ (but adds additional noise before each line...)
