From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Sun, 05 Jul 2026 19:26:59 +0000
Message-ID: <528494.r4631877967@nixpkgs.nixlore.dev>
In-Reply-To: <528494@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#pullrequestreview-4631877967
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would merge this if someone with a Darwin box shows that the build works there. (I think switching to `autoreconfHook` should have fixed the previous error, but I don't know for sure.)

Reviewed-by: rhendric <rhendric@users.noreply.github.com>
