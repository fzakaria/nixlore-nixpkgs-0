From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Sat, 16 May 2026 03:37:02 +0000
Message-ID: <486645.c4465418266@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4465418266
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks a lot, I think I've also found a way to make it work in devenv using the same let in block and env u mentioned, I didn't finish to compile but I didn't hit any error where I usually do so I think it'll work, I'll prolly try to fully compile with both the devenv and flake later today
