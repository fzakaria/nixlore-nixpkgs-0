From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Fri, 05 Dec 2025 08:49:39 +0000
Message-ID: <464965.c3615865183@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3615865183
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On COSMIC, `wfica` works for me, but scaling is off.

On sway, I need to make sure to *not* have the window as fullscreen, otherwise scaling is off. I didn't extensively try, but I think scaling works once I resize the window (for example by going fullscreen and back or so).

This was already the case for earlier versions, though.
