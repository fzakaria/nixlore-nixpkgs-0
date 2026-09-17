From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache server seemingly blocks proxy which speeds up connection for certain countries
Date: Thu, 17 Sep 2026 17:49:20 +0000
Message-ID: <564288.c5718831925@nixpkgs.nixlore.dev>
In-Reply-To: <564288@nixpkgs.nixlore.dev>
References: <564288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564288#issuecomment-5718831925
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect we do that intentionally, more likely Fastly doing it on their own or someone in-between.  (at least some types of proxies may seem problematic to some operators)
