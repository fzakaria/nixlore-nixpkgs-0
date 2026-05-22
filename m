From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Fri, 22 May 2026 01:28:21 +0000
Message-ID: <522859.c4514162496@nixpkgs.nixlore.dev>
In-Reply-To: <522859@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859#issuecomment-4514162496
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glitchtip` fails due to `python3.14-django-stubs-5.2.9` failing in tests, which also happens for me on master (8e5d223d8c6c60b8e0ff929b959c9c9f081e8034)
