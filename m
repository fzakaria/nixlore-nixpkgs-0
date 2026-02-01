From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Sun, 01 Feb 2026 19:33:12 +0000
Message-ID: <485732.c3831820888@nixpkgs.nixlore.dev>
In-Reply-To: <485732@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#issuecomment-3831820888
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does that because it otherwise doesn't find it's rust dependencies correctly. We received this code by Janne (in the public #gitlab:nixos.org matrix room) as a recommendation and I couldn't come up with a different solution in ~4 hours. If you have one, I'm happy to take it.
