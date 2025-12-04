From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.38.0 -> 1.39.0
Date: Thu, 04 Dec 2025 20:30:22 +0000
Message-ID: <467070.c3614207614@nixpkgs.nixlore.dev>
In-Reply-To: <467070@nixpkgs.nixlore.dev>
References: <467070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467070#issuecomment-3614207614
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didnt think about running the tests on my aarch64 machine, tho that interestingly works without any issues, i also noticed that it works when i removed the SysCallFilter from the module.

 so i am extra confused that the test works.
I initially guessed, that its an aarch related issue.
