From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sun, 18 Oct 2026 03:38:21 +0000
Message-ID: <572065.rc4305590695@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4302473834@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4302473834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4305590695
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -316,6 +316,19 @@ Delete on sight:
> [...]
> +This is [semantic line break](https://sembr.org/).
> +It makes reviews and suggestions much easier, since GitHub's review system is based on lines.
> +
> +A single line break on source markdown renders output in the same line.
> +Two consecutive line breaks will render a line break in the output.
> +
> +Not everything has been migrated to this format yet.
> +Please always use it for new content.

It's great to remove lines! removed in https://github.com/NixOS/nixpkgs/pull/572065/commits/80af923f1f17df3513d989ffe42d06b043dd1297
