From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: remove
Date: Wed, 20 Aug 2025 19:07:49 +0000
Message-ID: <435349.c3207700181@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349#issuecomment-3207700181
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[patroni](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pa/patroni/package.nix) uses [python-etcd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-etcd/default.nix#L36) which depends on `etcd_3_4`

CC @de11n @invokes-su
