From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 154.0-2 -> 154.0.1-2
Date: Thu, 27 Aug 2026 08:26:24 +0000
Message-ID: <556783.c5436411044@nixpkgs.nixlore.dev>
In-Reply-To: <556783@nixpkgs.nixlore.dev>
References: <556783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556783#issuecomment-5436411044
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cleanup: `fetchSubmodules = true;` is redundant as upstream source doesn't contain any since [`8d62bd7`](https://librewolf.dev/librewolf/source/commit/8d62bd79c51f02e67267cd8cc962a9822d0c328d).

Pushed a commit for that.
