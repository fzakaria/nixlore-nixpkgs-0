From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 08 Apr 2026 12:57:17 +0000
Message-ID: <494583.c4206387257@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4206387257
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently building that newer version as well.

Ceph `v20.2.1` builds and passes tests on top of this PR. Diff: https://github.com/NixOS/nixpkgs/commit/6486c804349addae0dad944c570a4ad9e3655732

I can also confirm tests pass on `v20.2.0` for me as is in this PR.

I'll read the rest of this PR and then also test it in my cluster.
