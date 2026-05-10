From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.0.0 -> 9.1.2
Date: Sun, 10 May 2026 15:55:36 +0000
Message-ID: <517386.r4259574457@nixpkgs.nixlore.dev>
In-Reply-To: <517386@nixpkgs.nixlore.dev>
References: <517386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517386#pullrequestreview-4259574457
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. You could also use `writableTmpDirAsHomeHook` as seen in the duplicate PR but this approach should be also fine.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
