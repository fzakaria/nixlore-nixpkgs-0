From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 22 Dec 2025 13:49:47 +0000
Message-ID: <453904.c3682158436@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3682158436
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve I reworded all commits to pass the new CI check

> EDIT: Update to my comment in ofborg readme if you follow the commit style it [should automatically build](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building) but in this case @aMOPel didn't use the commit styling which kinda refers to my block.

I did not see the tests in the CI.

Did you see that my tests are in `/pkgs/test/build-deno-package`, while the code is in `/pkgs/build-support/deno/fetch-deno-deps`?

Do I need to follow a specific naming convention in the folder names?
