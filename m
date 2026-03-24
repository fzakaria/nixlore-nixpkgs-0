From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Tue, 24 Mar 2026 12:55:33 +0000
Message-ID: <487214.c4118031842@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-4118031842
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so upstream 6.0.0 "stable" is out, and it warns about being unstable when you try to build it with Qt6, which is fun... However, I really want KF5 gone by 26.05, so I think we should still get this in, and people that want the old version can use the flatpak or whatever.
