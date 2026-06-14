From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-discord: drop
Date: Sun, 14 Jun 2026 02:10:49 +0000
Message-ID: <529299.r4492302121@nixpkgs.nixlore.dev>
In-Reply-To: <529299@nixpkgs.nixlore.dev>
References: <529299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529299#pullrequestreview-4492302121
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we should just drop it, it's been 3 years, it already officially was set as unmaintained once but then "rescued" via the foundation, which in reality meant element, which have not spent much of any resources on any bridges other than matrix-hookshot, somewhat the irc bridge, and maybe the slack bridge?

They used to maintain these things for their SaaS-platform, but I dont think it really includes these kinds of bridges anymore, their focus has shifted.

So I just don't see the answer being anything other than that it is unmaintained.

Reviewed-by: D4ndellion <D4ndellion@users.noreply.github.com>
