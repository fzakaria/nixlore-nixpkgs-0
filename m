From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: 0.17.4 -> 0.17.5
Date: Mon, 12 Oct 2026 21:38:06 +0000
Message-ID: <534841.r5496225684@nixpkgs.nixlore.dev>
In-Reply-To: <534841@nixpkgs.nixlore.dev>
References: <534841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534841#pullrequestreview-5496225684
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelogs look fine. built `libass` on all three major platforms, and and built `ffmpeg-headless`, `gst_all_1.gst-plugins-bad`, and `mpv-unwrapped` on x86_64-linux. many of the other deps are unfortunately too hefty to rebuild right now, but this should be Fine™.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
