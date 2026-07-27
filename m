From: "jagu-sayan" <jagu-sayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scryer: init at 0.17.2
Date: Mon, 27 Jul 2026 16:31:31 +0000
Message-ID: <546327.c5093989903@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327#issuecomment-5093989903
X-GitHub-Login: jagu-sayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I replaced `rev` by `tag` in `fetchFromGithub` because CI was failling after doing that https://github.com/NixOS/nixpkgs/pull/534564#discussion_r3650445197
