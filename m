From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Sat, 05 Sep 2026 04:15:35 +0000
Message-ID: <538986.c5549277720@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5549277720
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this PR passes in there. We've had discussions about enabling all these 64-bit numbers on i686-linux by default, but... in the end noone felt like putting the work into it, probably because of decreasing importance of the platform.
