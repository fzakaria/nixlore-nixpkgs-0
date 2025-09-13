From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad-gooey: apply upstream PR to fix build
Date: Sat, 13 Sep 2025 16:13:12 +0000
Message-ID: <442570.c3288585366@nixpkgs.nixlore.dev>
In-Reply-To: <442570@nixpkgs.nixlore.dev>
References: <442570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442570#issuecomment-3288585366
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don't need to modify the patch itself then it's better to use `fetchpatch2` instead of vendoring the patch here.

No. It's still an unmerged PR and subject to change. This is why it's vendored here.
