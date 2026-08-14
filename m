From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Fri, 14 Aug 2026 09:02:18 +0000
Message-ID: <549486.r4935103964@nixpkgs.nixlore.dev>
In-Reply-To: <549486@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#pullrequestreview-4935103964
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Things have changed a bit in the last months for nixpkgs docs direction:

We have a short guide for writing function reference docs:
- https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#writing-function-documentation (just the section about writing function docs)
For general prose style:
- https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md

I really appreciate this contribution. It's accurate enough to merge after a rewrite, but it  
currently reads like an explainer, not like the rest of build-support.md 

Needs to be aligned a bit more then it's good to merge 👍
Also don't get overwhelmed by my comments; If you read the linked styleguide it will hopefully make more sense ;)
