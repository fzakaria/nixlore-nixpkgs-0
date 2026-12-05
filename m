From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] openexr: 3.4.18 -> 3.4.19
Date: Sat, 05 Dec 2026 02:46:13 +0000
Message-ID: <596568.r6199928253@nixpkgs.nixlore.dev>
In-Reply-To: <596568@nixpkgs.nixlore.dev>
References: <596568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596568#pullrequestreview-6199928253
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog and diff looks non-breaking, seems fine. built `openexr` on all three major platforms and some revdeps (`libjxl`, `swayimg`, `openimageio`, `gst_all_1.gst-plugins-bad`) on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
