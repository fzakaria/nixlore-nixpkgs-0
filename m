From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Thu, 20 Nov 2025 07:43:44 +0000
Message-ID: <462933.c3556397109@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3556397109
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjarrat It was a memory error, I could not see on my local machine as it was not filling up, but was on remote workers.
It started failing on my end when I started having more apps running.

@xiaoxiangmoe fixed the issue [here](https://github.com/NixOS/nixpkgs/pull/463227)!
