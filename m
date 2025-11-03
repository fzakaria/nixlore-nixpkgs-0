From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: apply paused HTTP/2 transfer fix
Date: Mon, 03 Nov 2025 16:44:01 +0000
Message-ID: <458142.r3411951326@nixpkgs.nixlore.dev>
In-Reply-To: <458142@nixpkgs.nixlore.dev>
References: <458142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458142#pullrequestreview-3411951326
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, both `curlMinimal` and `curl` build with this. The change itself was merged upstream, and the documentation around it makes sense. I don't see any issues why we wouldn't want this in nixpkgs.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
