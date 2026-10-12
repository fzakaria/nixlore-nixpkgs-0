From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjpeg: fetch patch for CVE-2026-6192
Date: Mon, 12 Oct 2026 11:02:00 +0000
Message-ID: <573146.c6122953800@nixpkgs.nixlore.dev>
In-Reply-To: <573146@nixpkgs.nixlore.dev>
References: <573146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573146#issuecomment-6122953800
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are unrelated failing `gjs` tests in `ffmpegHeadless`, other than that the passthru tests which did no depend on ffmpeg built.
