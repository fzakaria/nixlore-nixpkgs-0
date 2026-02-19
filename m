From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] xray: 25.10.15 -> 26.2.6
Date: Thu, 19 Feb 2026 04:24:54 +0000
Message-ID: <490761.c3924616977@nixpkgs.nixlore.dev>
In-Reply-To: <490761@nixpkgs.nixlore.dev>
References: <490761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490761#issuecomment-3924616977
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are some breaking changes, eg [XTLS/Xray-core@2c92339](https://github.com/XTLS/Xray-core/commit/2c92339f95fe9aa493b6ae51d3b07017a44c4014)
> 
> can someone that is using xray comment ?

It's a feature you should only allow when developing

You can use a cert instead on a web facing service
