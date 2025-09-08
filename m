From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: remove
Date: Mon, 08 Sep 2025 18:15:15 +0000
Message-ID: <435349.c3267393438@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349#issuecomment-3267393438
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'd have to hold off until patroni (or any of the python bindings available) becomes compatible with newer versions of etcd. Depends on how long that will take though. But IMO we can wait until the next release in november with this PR.
