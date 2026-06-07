From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Sun, 07 Jun 2026 18:51:14 +0000
Message-ID: <529086.c4643678631@nixpkgs.nixlore.dev>
In-Reply-To: <529086@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#issuecomment-4643678631
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually only python313Packages.django-q2 builds on hydra, it is broken on python314Packages so seems like this change doesn't cause any regressions.
