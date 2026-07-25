From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2enc: 0.31 -> 0.32
Date: Sat, 25 Jul 2026 05:18:17 +0000
Message-ID: <533417.r4778546328@nixpkgs.nixlore.dev>
In-Reply-To: <533417@nixpkgs.nixlore.dev>
References: <533417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533417#pullrequestreview-4778546328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @dotlambda do you know how much an update to jbig2enc can influence ocrmypdf?

It shouldn't matter much because OCRmyPDF just (optionally) runs its executable and there are also tests for this functionality.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
