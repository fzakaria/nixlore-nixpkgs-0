From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] update and fix `scipopt-*` packages
Date: Thu, 15 Jan 2026 23:45:52 +0000
Message-ID: <463827.c3757402354@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827#issuecomment-3757402354
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mdaniels5757 for merging! Could this be backported to 25.11? 
`zimpl`, and thus also `scipopt-scip` and `ortools` is also broken there: https://github.com/NixOS/nixpkgs/issues/468912
