From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-shadercross: 0-unstable-2026-03-01 -> 0-unstable-2026-04-11
Date: Sun, 12 Apr 2026 10:23:35 +0000
Message-ID: <509175.c4231294960@nixpkgs.nixlore.dev>
In-Reply-To: <509175@nixpkgs.nixlore.dev>
References: <509175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509175#issuecomment-4231294960
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems `-DBUILD_SHARED_LIBS` was removed? I do not know enough cmake to understand how to pivot to `TARGET SDL3::SDL3-shared`
