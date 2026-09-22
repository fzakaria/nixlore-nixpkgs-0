From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwl: fix extraSessionCommands
Date: Tue, 22 Sep 2026 15:18:42 +0000
Message-ID: <451077.c5779101627@nixpkgs.nixlore.dev>
In-Reply-To: <451077@nixpkgs.nixlore.dev>
References: <451077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451077#issuecomment-5779101627
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #563341 seems like a much simpler approach, but does not yet touch `extraSessionCommands`. Would it make sense to move `extraSessionCommands` into `dwl -s`?

I don't know much about DWL, or about systemd stuff, I just happen to have written these modules while back (with some issues). I'm happy to close this PR if there is a simpler solution.
