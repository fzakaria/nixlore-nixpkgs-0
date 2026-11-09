From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: sync the PR template and allow adapting the checkboxes
Date: Mon, 09 Nov 2026 17:57:01 +0000
Message-ID: <585559.rc4516091360@nixpkgs.nixlore.dev>
In-Reply-To: <585559.rc4516061204@nixpkgs.nixlore.dev>
References: <585559@nixpkgs.nixlore.dev> <585559.rc4516061204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585559#discussion_r4516091360
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -298,6 +315,7 @@ When doing a review:
>  - Aim to drive the proposal to a timely conclusion.
>  - Focus on the proposed changes and keep the scope narrow.
>  - Help the contributor prioritise their efforts towards getting their change merged.
> +- Leave the [pull request template][pr-template] alone: which entries are ticked, and whether inapplicable ones were removed, is not a merge requirement and not worth review time.

This was more meant as a remark: do not bikeshed the way these things are filled. Focus on the contents / intent. A PR that refuse to tick CONTRIBUTING or automation in clear violation of those should not see this line applicable to it because it has bigger problems.
A PR that is reasonable and forgot to tick those is unproblematic.
