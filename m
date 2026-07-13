From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:58:50 +0000
Message-ID: <541292.c4954028146@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-4954028146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe there’s a more obvious name here

`mergeAttrsListLeftPrecedence`?
But if we want this to be used a lot because it's faster, I'd prefer to stick with the shorter name.
