From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages: add withPackages to coq, refer to fixpoint in withPackages
Date: Fri, 11 Sep 2026 20:50:35 +0000
Message-ID: <561672.c5640475693@nixpkgs.nixlore.dev>
In-Reply-To: <561672@nixpkgs.nixlore.dev>
References: <561672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561672#issuecomment-5640475693
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, I have a rocqide binary which I can execute and in which I can run From Equations Require Import Equations. successfully.

My bad! I tried `coqide` from rocqPackages and then gave up because it was marked broken.

> However, contrary to your claim, it appears that rocqide does not require the coq compat binaries.

It was a misunderstanding. I didn't know rocqide is now a package on its own.

Thanks for the clarification, and sorry for the noise!
