From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Wed, 02 Dec 2026 20:35:42 +0000
Message-ID: <593521.c7357992569@nixpkgs.nixlore.dev>
In-Reply-To: <593521@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#issuecomment-7357992569
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed a typo -- `runHook reBuild` should be `runHook preBuild` -- and this should be good to go :)
