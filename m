From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Sun, 01 Mar 2026 05:46:50 +0000
Message-ID: <493291.c3979198397@nixpkgs.nixlore.dev>
In-Reply-To: <493291@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#issuecomment-3979198397
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and pushed the version I had with the code that removes declarative bots when they're removed from the config. I used a slight variation of the sample I posted that is more resilient to potentially missing files.
