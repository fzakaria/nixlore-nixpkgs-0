From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protobuf4: fix for setuptools >= 81
Date: Wed, 22 Jul 2026 21:59:10 +0000
Message-ID: <544698.c5052056051@nixpkgs.nixlore.dev>
In-Reply-To: <544698@nixpkgs.nixlore.dev>
References: <544698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544698#issuecomment-5052056051
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

formatter failure in https://github.com/NixOS/nixpkgs/actions/runs/29960193986/job/89059271897?pr=544698 is _odd_ but seems to also happen on master here and there. fixed by re-running. probably just github being github(tm)
