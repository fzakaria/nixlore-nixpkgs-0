From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-canary: init at 0.5.0
Date: Sun, 21 Sep 2025 15:49:36 +0000
Message-ID: <444907.c3316079009@nixpkgs.nixlore.dev>
In-Reply-To: <444907@nixpkgs.nixlore.dev>
References: <444907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444907#issuecomment-3316079009
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The project is called `container-canary` but in their [Makefile](https://github.com/NVIDIA/container-canary/blob/4c667f7ebbaff326ef840be8fd97cb316232fcc2/Makefile#L5-L15) they build a binary called `canary`.
> 
> if they want the executable to be called `canary`, i think we should respect that. it's also shorter than `container-canary`

Alright, let's keep it at `canary`
