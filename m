From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widelands: 1.3 -> 1.3.1
Date: Mon, 06 Jul 2026 07:54:16 +0000
Message-ID: <492904.c4890398094@nixpkgs.nixlore.dev>
In-Reply-To: <492904@nixpkgs.nixlore.dev>
References: <492904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492904#issuecomment-4890398094
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the libX11 part is easy; https://github.com/7c6f434c/nixpkgs/tree/widelands-deps

But now it has an OpenGL error which I don't understand (I don't see a ENOENT that would match…)
