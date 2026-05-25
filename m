From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql: 17 -> 18
Date: Mon, 25 May 2026 14:10:58 +0000
Message-ID: <523786.c4534907162@nixpkgs.nixlore.dev>
In-Reply-To: <523786@nixpkgs.nixlore.dev>
References: <523786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523786#issuecomment-4534907162
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only one regression in the list of failures: `pgcopydb`, for which I just added some commits to fix it.
