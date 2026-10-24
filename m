From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Sat, 24 Oct 2026 18:36:01 +0000
Message-ID: <576185.c6388010448@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6388010448
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All this can be handled by using `--option sandbox false` as Hydra does.

I understand it's a fun problem, and may I ask you switch your attention on fixing broken packages?
