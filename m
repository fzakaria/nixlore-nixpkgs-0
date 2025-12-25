From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dockerTools:_preserve_xattrs_from_buildImage_ro?= =?utf-8?q?ot-layer_and_layeredIm=E2=80=A6?=
Date: Thu, 25 Dec 2025 13:42:19 +0000
Message-ID: <463986.c3691455123@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986#issuecomment-3691455123
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth

> I'm sorry to burden you with this

Don't be. Your feedback is much appreciated, thanks, and I honestly haven't thought of that :)

I've added an extra commit on the branch with the flag `preserveXAttrsInRootLayer`, defaulting to false as you suggest.

Let me know what you think.
