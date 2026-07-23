From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calf: don't build gtk2 gui
Date: Thu, 23 Jul 2026 14:35:57 +0000
Message-ID: <544722.c5059694397@nixpkgs.nixlore.dev>
In-Reply-To: <544722@nixpkgs.nixlore.dev>
References: <544722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544722#issuecomment-5059694397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main in-tree dependent is `easyeffects`, which still builds. from what we gather, easyeffects shouldn't be affected by removing the gui at all, but would appreciate if the maintainers could confirm that this is unlikely to cause problems: @getchoo @Aleksanaa @Gliczy

I've been using easyeffects for a long time without gtk2, in my experience it works perfectly without it.
