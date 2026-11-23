From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: load a potential system wide git config file
Date: Mon, 23 Nov 2026 19:33:46 +0000
Message-ID: <579716.c7111779659@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716#issuecomment-7111779659
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind which one goes in first, but +1 to better documentation. it is a breaking change and there is upstream kernel threads between git and apple devs that I think should be included with the change in the commit message or comments so that this context is available to maintinaers in the future
