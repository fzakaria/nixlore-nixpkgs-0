From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge-rev: service works only on manual execution
Date: Sun, 23 Nov 2025 09:10:15 +0000
Message-ID: <464206.c3567655075@nixpkgs.nixlore.dev>
In-Reply-To: <464206@nixpkgs.nixlore.dev>
References: <464206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464206#issuecomment-3567655075
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I can't reproduce the problem on my machine on v2.4.2. Also, v2.4.3 is released, and the service has been totally rewritten, so I recommend you to try out #461294 first, and you can cherry-pick this commit to your local copy of nixpkgs. Or if you are not in a hurry, you can wait for the next nixos-unstable release, which will be in a few days.
