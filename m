From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Fri, 26 Dec 2025 15:03:08 +0000
Message-ID: <462625.c3692983121@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-3692983121
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been fixed for 25.11 as well as unstable for a while. It never made it into 25.05. I will change the issue title to discuss getting curl with c-ares to work properly.

This commit for reverting c-ares doesn't seem to have made it to master & unstable branches yet. It's still in staging.
