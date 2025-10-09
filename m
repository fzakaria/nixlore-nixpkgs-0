From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmium: add cmakeFlags for CMake >= 3.5
Date: Thu, 09 Oct 2025 08:43:03 +0000
Message-ID: <450027.c3384783993@nixpkgs.nixlore.dev>
In-Reply-To: <450027@nixpkgs.nixlore.dev>
References: <450027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450027#issuecomment-3384783993
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff  thanks for the fix. Just a remark about the process: from `maintainers/README.md`:

> For most packages, we expect committers to wait at least a week before merging changes not endorsed by a package maintainer (which may be themselves).
This should leave enough time for the maintainers to provide feedback.

Do we have a good reason to bypass this? AFAIK ZHF is still far away.

In addition, to avoid follow-ups to address @LunNova feedback, waiting a bit more would also give time for the geospatial team to actually help, as we track breakage of our packages and fix them.

Thanks for your understanding :-)
