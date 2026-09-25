From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datamodel-code-generator: fix `mainProgram`
Date: Fri, 25 Sep 2026 10:20:45 +0000
Message-ID: <561943.r5316535768@nixpkgs.nixlore.dev>
In-Reply-To: <561943@nixpkgs.nixlore.dev>
References: <561943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561943#pullrequestreview-5316535768
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @poliorcetics, thanks for the PR! We have this little issue with `datamodel-code-generator`: the name of the package and the name of the command are different. This fix looks great! I also tested it in my `x86_64-linux` machine and it works flawlessly. 😄

Reviewed-by: ilovelinux <ilovelinux@users.noreply.github.com>
