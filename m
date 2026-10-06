From: "plant99" <plant99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: Add stripExclude for data files in pydicom
Date: Tue, 06 Oct 2026 18:47:31 +0000
Message-ID: <569797.c6023140601@nixpkgs.nixlore.dev>
In-Reply-To: <569797@nixpkgs.nixlore.dev>
References: <569797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569797#issuecomment-6023140601
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @bcdarwin !

I believe that `deid`, `pylibjpeg-rle` packages (also possibly maintained by you) can be patched in a similar fashion for their currently failing `aarch64-darwin` builds. Is it okay if I raise another MR after this for them?
