From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount: 3.1.0 -> 3.2.0
Date: Fri, 19 Sep 2025 10:27:13 +0000
Message-ID: <444175.c3311634822@nixpkgs.nixlore.dev>
In-Reply-To: <444175@nixpkgs.nixlore.dev>
References: <444175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444175#issuecomment-3311634822
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me

Broken builds for fava and beanquery seems to be caused by beanquery and addressed in https://github.com/NixOS/nixpkgs/pull/444290

If necessary we could wait for it to be merged first and then re-run tests.
