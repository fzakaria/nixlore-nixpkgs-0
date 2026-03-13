From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:10:47 +0000
Message-ID: <498801.c4056265146@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056265146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can probably safely assume that a user is able to read logs if they can call nixos-rebuild?

No, that is not actually true.
