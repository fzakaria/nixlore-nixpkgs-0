From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Tue, 16 Jun 2026 18:31:18 +0000
Message-ID: <532394.c4722049891@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4722049891
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I still see the same crashes ~~with the patch applied~~. Closing for now.

edit: I made a mistake in the last test setup and didn't really run with the patch.  I guess it got a bit too late yesterday. I'll retry with the patch actually applied and see if it still produces these crashes.
