From: "james-conn" <james-conn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 21:22:08 +0000
Message-ID: <523491.c4529995303@nixpkgs.nixlore.dev>
In-Reply-To: <523491@nixpkgs.nixlore.dev>
References: <523491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491#issuecomment-4529995303
X-GitHub-Login: james-conn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is the point of lensfundatabases

My thinking was that if a user wants to override the lens databases then they can pass this arg.  Maybe they have an obscure lens that doesn't exist in lensfun or they urgently need updated lenses and can't wait for a nixpkgs bump.
