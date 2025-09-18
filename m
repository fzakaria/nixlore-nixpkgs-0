From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: Move shell completions to package
Date: Thu, 18 Sep 2025 17:23:11 +0000
Message-ID: <444067.c3308675240@nixpkgs.nixlore.dev>
In-Reply-To: <444067@nixpkgs.nixlore.dev>
References: <444067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444067#issuecomment-3308675240
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shell completions are usually handled by packages themselves

yes, they are: either the package has them or not.

welp, it's up to the user whether to enable them and how to set up, but, anyway, it's mostly a matter of changing a package recipe
