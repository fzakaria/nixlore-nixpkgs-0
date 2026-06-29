From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix build with newer nodejs versions by bumping yauzl
Date: Mon, 29 Jun 2026 11:33:34 +0000
Message-ID: <536292.c4831991015@nixpkgs.nixlore.dev>
In-Reply-To: <536292@nixpkgs.nixlore.dev>
References: <536292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536292#issuecomment-4831991015
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is quite clever

I value clear patches over unclear "clever" patches. This "cleverness" is fragile, while patching lock files is exactly the expected solution.
