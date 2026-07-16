From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.snuggs: migrate to pyproject
Date: Thu, 16 Jul 2026 08:33:27 +0000
Message-ID: <538797.r4711887165@nixpkgs.nixlore.dev>
In-Reply-To: <538797@nixpkgs.nixlore.dev>
References: <538797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538797#pullrequestreview-4711887165
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pyproject migration itself looks good. I built it against current `master` and verified the installed package with the README example. I left two small cleanup suggestions inline for the obsolete test workaround and extra `click` dependency.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
