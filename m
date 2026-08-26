From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: select ffmpeg by the libavcodec each browser prefers
Date: Wed, 26 Aug 2026 19:54:38 +0000
Message-ID: <554652.c5430367444@nixpkgs.nixlore.dev>
In-Reply-To: <554652@nixpkgs.nixlore.dev>
References: <554652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554652#issuecomment-5430367444
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt when you have a moment: follow-up to the firefox-ffmpeg versioning in #548879, where I mentioned adding a tier when ffmpeg 9 support landed. ESR 140 and all other consumers now support ffmpeg 8, so the 7 tier goes away, replaced by 8.
