From: "TurnrDev" <TurnrDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 12.1.0 -> 12.1.1
Date: Wed, 13 May 2026 08:26:42 +0000
Message-ID: <518332.c4438914302@nixpkgs.nixlore.dev>
In-Reply-To: <518332@nixpkgs.nixlore.dev>
References: <518332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518332#issuecomment-4438914302
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see! And from the logs, the auto update script for the first version I contributed was failing because of that node binary name change. Which is why that was so far behind. Good to know I don't need to update this package by hand, and good to know there's a system in place for auto-updating other packages. 

Thank you for all the links, I'll be sure to dive in further when I get around to adding an update script to other packages.
