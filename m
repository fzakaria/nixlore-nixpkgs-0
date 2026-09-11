From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owi, ocamlPackages.smtml: add combined updateScript
Date: Fri, 11 Sep 2026 07:44:41 +0000
Message-ID: <491398.c5631164069@nixpkgs.nixlore.dev>
In-Reply-To: <491398@nixpkgs.nixlore.dev>
References: <491398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491398#issuecomment-5631164069
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 and @phanirithvij, all of this is mostly blocked by Codex needing to be published in nixpkgs.
But two things you should know:
- it only works with an unreleased version of Codex (I'm working with the author and he will integrate our changes at some point and publish a new version) ;
- Codex is in the process of getting a new name, so, I'd rather wait for it to be published with its new name before starting packaging anything, otherwise this will be more work where we can simply wait.
