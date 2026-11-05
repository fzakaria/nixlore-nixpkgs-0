From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.7.2 -> 3.3.13
Date: Thu, 05 Nov 2026 14:35:13 +0000
Message-ID: <581890.c6660666920@nixpkgs.nixlore.dev>
In-Reply-To: <581890@nixpkgs.nixlore.dev>
References: <581890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581890#issuecomment-6660666920
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet checked if the v2->v3 update is breaking, but I'm assuming it is.
Supposedly we can't make breaking changes now (#567567), but it seems reasonable to make an exception for this given we don't want to ship a vulnerable package if we can avoid it. I'll ask around.

I'll try to review later today if I find the time.
