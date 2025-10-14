From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: fix build with cmake 4
Date: Tue, 14 Oct 2025 18:18:13 +0000
Message-ID: <451394.r3336915949@nixpkgs.nixlore.dev>
In-Reply-To: <451394@nixpkgs.nixlore.dev>
References: <451394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451394#pullrequestreview-3336915949
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tbh i'd prefer a bump to `-unstable`. Seeing as submodules are involved, i will accept the cmake flag for this though (as i said in the tracking issue where you asked me about this).

Tested this builds and runs on `x86_64-linux`

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
