From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcp-brutal: init at 1.0.3
Date: Mon, 24 Nov 2025 14:52:05 +0000
Message-ID: <464303.c3571179884@nixpkgs.nixlore.dev>
In-Reply-To: <464303@nixpkgs.nixlore.dev>
References: <464303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464303#issuecomment-3571179884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is this and why do we need it?

A TCP congestion control algorithm customized for the Chinese network environment, ported from the Hysteria project.

Primarily used for TCP-based proxy protocol connections to bypass the Great Firewall (GFW).

There will always be Chinese users who need it, including me.
