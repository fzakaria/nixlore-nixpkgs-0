From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.29.0 -> 1.29.1
Date: Fri, 12 Sep 2025 15:02:23 +0000
Message-ID: <439317.c3285636118@nixpkgs.nixlore.dev>
In-Reply-To: <439317@nixpkgs.nixlore.dev>
References: <439317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439317#issuecomment-3285636118
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.29.1 fixes an issue that causes a crash on `i686-linux` targets. I can't run `nixpkgs-review` on this machine because it would probably run OOM and/or take a couple of days to complete, but I can confirm it works 👍🏼
