From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 06:56:09 +0000
Message-ID: <542081.r5452813116@nixpkgs.nixlore.dev>
In-Reply-To: <542081@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#pullrequestreview-5452813116
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I thought `__structuredAttrs` was already default by `buildPythonApplication`, but it isn't, must have misremembered. Other than that Whisp is already on 1.6.1 now so would be great if you could bump the version or we can do in a follow-up PR.

Also I'd like to help out maintaining, so if you want you can add me as a maintainer, or I can do so in a follow-up PR :)

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
