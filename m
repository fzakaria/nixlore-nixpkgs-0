From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] perlPackages.TemplateToolkit: 3.101 -> 3.106
Date: Mon, 20 Jul 2026 15:19:07 +0000
Message-ID: <543883.r4736306509@nixpkgs.nixlore.dev>
In-Reply-To: <543883@nixpkgs.nixlore.dev>
References: <543883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543883#pullrequestreview-4736306509
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified as an exact patch-equivalent cherry-pick of #543520 onto the current `release-26.05` tip. The pre-change TemplateToolkit expression matches the source PR base, and the range diff contains only the expected cherry-pick provenance. The exact head builds successfully on x86_64-linux with all 3306 upstream tests passing.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
