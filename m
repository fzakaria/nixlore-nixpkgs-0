From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expliot: update overrides
Date: Fri, 12 Sep 2025 05:43:53 +0000
Message-ID: <442199.c3283762172@nixpkgs.nixlore.dev>
In-Reply-To: <442199@nixpkgs.nixlore.dev>
References: <442199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442199#issuecomment-3283762172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't done any python packaging in a while but these 2 libraries dont seem present in rpoject ?

Indeed, the failure is in an override.

```bash
...9nrrrs21pf21-python3.13-cmd2-1.5.0.drv' failed with exit code 1;
``
