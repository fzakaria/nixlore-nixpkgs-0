From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "curl: backport performance patch"
Date: Wed, 24 Jun 2026 10:44:31 +0000
Message-ID: <534765.c4788413643@nixpkgs.nixlore.dev>
In-Reply-To: <534765@nixpkgs.nixlore.dev>
References: <534765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534765#issuecomment-4788413643
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried building Lix against the latest curl RC at the time and observed the same hang during it's checkPhase.

As that release is out now, I will rebuild Lix to see if it was magically fixed.
