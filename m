From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor package definitions
Date: Sun, 10 Aug 2025 16:27:18 +0000
Message-ID: <432243.c3172750338@nixpkgs.nixlore.dev>
In-Reply-To: <432243@nixpkgs.nixlore.dev>
References: <432243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432243#issuecomment-3172750338
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the `sourceRoot` changes are acceptable!

There was an effort made to reduce assuming that the directory's name is going to be `source`. This goes against it.
