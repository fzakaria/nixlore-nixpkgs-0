From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] docker_28: mark as vulnerable
Date: Sat, 23 May 2026 10:11:03 +0000
Message-ID: <523061.c4525026922@nixpkgs.nixlore.dev>
In-Reply-To: <523061@nixpkgs.nixlore.dev>
References: <523061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523061#issuecomment-4525026922
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating the default to `docker_29` is in itself breaking. I would not recommend this. Users can choose themself whether they want to update or keep using the vulnerable version.

I guess I'm too used to backport bumping defaults from electron land. I'll remove that commit.
