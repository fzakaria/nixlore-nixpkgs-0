From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: add `meta.pkgConfigModules`, split outputs
Date: Fri, 11 Sep 2026 08:12:09 +0000
Message-ID: <560607.c5631455117@nixpkgs.nixlore.dev>
In-Reply-To: <560607@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607#issuecomment-5631455117
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the pkg config passthru tests, I've opened https://github.com/NixOS/nixpkgs/pull/562204

---

Looks like the issue was reported upstream a while back: https://github.com/protobuf-c/protobuf-c/issues/764#issue-2855416374

I've opened https://github.com/NixOS/nixpkgs/pull/562223 to address it
