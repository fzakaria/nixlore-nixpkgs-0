From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 13 Sep 2025 17:09:31 +0000
Message-ID: <442652.c3288645417@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3288645417
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream supports Python 3.12 on 19.2.3 though: https://github.com/ceph/ceph/blob/c92aebb279828e9c3c1f5d24613efca272649e62/do_cmake.sh#L23
