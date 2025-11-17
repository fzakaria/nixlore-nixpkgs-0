From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.64.2 -> 2.65.0
Date: Mon, 17 Nov 2025 17:42:24 +0000
Message-ID: <462629.c3543115216@nixpkgs.nixlore.dev>
In-Reply-To: <462629@nixpkgs.nixlore.dev>
References: <462629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462629#issuecomment-3543115216
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the original goal was to fix dependency issue, and then we noticed that we were also one version behind -- so this PR was introduced with both changes.

Since this one works as expected, @Daholli how about we close that one and merge this one only?
