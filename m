From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Sat, 06 Jun 2026 17:53:33 +0000
Message-ID: <496303.c4639895822@nixpkgs.nixlore.dev>
In-Reply-To: <496303@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#issuecomment-4639895822
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu

I applied your patch for VM tests to the branch, and added a conditional to the package for allowing optional security disablement.

I've also (inspired by another package) added an updateScript, which means I'll get notified when the package has a new release available.

Would you like me to add you as co-maintainer?
