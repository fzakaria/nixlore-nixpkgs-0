From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 29 Apr 2026 05:55:15 +0000
Message-ID: <477149.rc3158884580@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3157054645@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3157054645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3158884580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,61 @@ following are specific to `buildPythonPackage`:
> [...]
> +
> +- `disabled`
> +- `pyproject`
> +- `format`
> +- `build-system`, `dependencies` and `optional-dependencies`
> +
> +
> +:::

No difference between any of these 3 options. I removed the newline before the `-->`.
