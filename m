From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: remove broken perf patch from curl
Date: Wed, 24 Jun 2026 08:20:46 +0000
Message-ID: <534757.c4787282249@nixpkgs.nixlore.dev>
In-Reply-To: <534757@nixpkgs.nixlore.dev>
References: <534757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534757#issuecomment-4787282249
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wrote in the Lix channel, I'm not super convinced this is a good idea because removing this patch might show up other bugs which are harder to debug. I would have recommended downgrading curl.
