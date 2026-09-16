From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.2.7 -> 0.3.2, bump to electron v43
Date: Wed, 16 Sep 2026 15:53:57 +0000
Message-ID: <555567.c5700443523@nixpkgs.nixlore.dev>
In-Reply-To: <555567@nixpkgs.nixlore.dev>
References: <555567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555567#issuecomment-5700443523
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even after hash correction, the build still fails offline on `zod-validation-error`, since 949/1110 lock entries lack `resolved` URLs. Please regenerate the lockfile.

I would have to patch theirs with a new one?
