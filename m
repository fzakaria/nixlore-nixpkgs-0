From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Fri, 13 Nov 2026 20:26:16 +0000
Message-ID: <587371.c6864012300@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#issuecomment-6864012300
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I unfortunately do not have 0.16.x instance. Personally, was going to skip directly from `0.15.5` to `1.1.1` (when it becomes available, since it has masked e-mail support in oss)
> 
> I think you do have to migrate to 0.16.27 first before migrating to 1.x, so....

i have personal server (ie, just me), so I am just going to spin up fresh `1.x` instance. Export data (mail, caldav, webdav, ...) from `0.15.x` instance, then import into `1.x`
