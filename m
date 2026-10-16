From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: fix eval after minio test drop
Date: Fri, 16 Oct 2026 20:01:08 +0000
Message-ID: <574962.c6223636500@nixpkgs.nixlore.dev>
In-Reply-To: <574962@nixpkgs.nixlore.dev>
References: <574962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574962#issuecomment-6223636500
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, i overlooked that it doesn't follow the commit conventions :see_no_evil: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

So it should be something along those lines:

```
minio-client: fix eval after minio test drop
```
