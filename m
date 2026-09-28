From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.32.0 -> 3.32.1
Date: Mon, 28 Sep 2026 10:53:11 +0000
Message-ID: <567822.c5868454028@nixpkgs.nixlore.dev>
In-Reply-To: <567822@nixpkgs.nixlore.dev>
References: <567822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567822#issuecomment-5868454028
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x11docker failed because xpra failed, which failed because it's tagged release got changed upstream.
https://github.com/NixOS/nixpkgs/pull/566948

So this should be good to merge.
