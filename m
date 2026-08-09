From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] vendor patches from opened prs
Date: Sun, 09 Aug 2026 18:10:27 +0000
Message-ID: <476406.c5233003982@nixpkgs.nixlore.dev>
In-Reply-To: <476406@nixpkgs.nixlore.dev>
References: <476406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476406#issuecomment-5233003982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR patches should **always** be either fetched via the actual commit(s) once merged

No. If the PR merges multiple commits into the target branch, it is easier to fetch one `pull` URL than multiple `commit` ones.
