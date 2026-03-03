From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.gtkttk: init at 0.9
Date: Tue, 03 Mar 2026 19:29:06 +0000
Message-ID: <496063.c3993081220@nixpkgs.nixlore.dev>
In-Reply-To: <496063@nixpkgs.nixlore.dev>
References: <496063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496063#issuecomment-3993081220
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good but I'm concerned about #410814. Does upstream plan to migrate to GTK3 eventually? If not I'm not sure we should merge this.

My bad, I wasn't aware GTK 2 was end of life. Unfortunately, I do not know if they plan on migrating. I have made an issue to ask about it (https://github.com/Geballin/gtkTtk/issues/11).

For now, I'll mark this as a draft and if I receive no response in a few months or so or the upstream developer says they do not plan to migrate, I'll close this PR.
