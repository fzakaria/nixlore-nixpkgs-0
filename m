From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard: set meta.mainProgram
Date: Mon, 26 Oct 2026 22:42:49 +0000
Message-ID: <579413.r5660091542@nixpkgs.nixlore.dev>
In-Reply-To: <579413@nixpkgs.nixlore.dev>
References: <579413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579413#pullrequestreview-5660091542
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

My `nix run nixpkgs#usbguard` did not produce a warning, but `lib.getExe` did.

Reviewed-by: tnias <tnias@users.noreply.github.com>
