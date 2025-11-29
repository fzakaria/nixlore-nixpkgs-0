From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Sat, 29 Nov 2025 21:32:11 +0000
Message-ID: <446904.c3591951882@nixpkgs.nixlore.dev>
In-Reply-To: <446904@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#issuecomment-3591951882
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are multiple issues with this one...Please separate the commit where you add the package and the commit where you add yourself to the maintainer list first :)

First
`maintainers: add <handle>`
and after that
`epson-tm-t88vi: init at 3.0.0.0`

Please take a look at the [contribution page](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests) to get more info.
