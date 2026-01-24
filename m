From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 17:09:23 +0000
Message-ID: <483352.c3795108440@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3795108440
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like localhost access is a common failure when running on github actions: I also had the same problem on #483361. Not sure how to work around it. Hopefully someone can run nixpgs-review on their local Darwin machine?
