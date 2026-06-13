From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: disabling bundled gmmlib
Date: Sat, 13 Jun 2026 00:33:07 +0000
Message-ID: <528535.c4696758637@nixpkgs.nixlore.dev>
In-Reply-To: <528535@nixpkgs.nixlore.dev>
References: <528535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528535#issuecomment-4696758637
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha that checks out. I agree this PR can be merged but I think there's a separate issue with vaapi copy hwdec. I'll try and look into it. I'm pulling out old flakes to compare historical builds rn bc even with my relatively nice modern hardware I simply cannot play 4k HDR content because it cannot maintain thermal load while software decoding and eventually throttles.
