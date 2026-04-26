From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox: init at 0.717.0.7170982
Date: Sun, 26 Apr 2026 20:29:39 +0000
Message-ID: <491420.c4322933676@nixpkgs.nixlore.dev>
In-Reply-To: <491420@nixpkgs.nixlore.dev>
References: <491420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491420#issuecomment-4322933676
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was getting a hash-missmatch on `x86_64-darwin` after having replaced that hash with the correct one, the application launched without any issues (I'm stuck on a white screen right now, might be an issue of my setup though).

Huh weird? I would check you setup first just to see if this is not the package that is causing the issue. Because when I run this with `nix run` it works fine. I will get around to trying this out in my config soon, I am currently in a rewrite of my entire config so a bit of downtime.
