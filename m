From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 20 Aug 2026 11:25:34 +0000
Message-ID: <524420.c5355215407@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-5355215407
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the delay, I guess I accidentally lied lol, I was reading over the documentation again, and have some more changes I wanted to make, but I went ahead and made them [on my own branch](https://github.com/nullcubee/nixpkgs/tree/nixos/pelican-module) since they were a lot more extensive/specific: https://github.com/oskardotglobal/nixpkgs/compare/nixos/pelican-module...nullcubee:nixpkgs:nixos/pelican-module

Feel free to edit as you see fit

EDIT: Changed a bit of the documentation around, since plugins stopped being able to be installed at all somewhere along my testing.

EDIT 2: Actually I might have figured out how to make plugins work inside the panel, but I might want to work on that in a separate PR anyways...?

EDIT 3: yeah idk if the plugins actually work, I'll just work on the plugins in a new PR.
