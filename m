From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusepy removal
Date: Thu, 21 May 2026 08:11:51 +0000
Message-ID: <522340.c4506125688@nixpkgs.nixlore.dev>
In-Reply-To: <522340@nixpkgs.nixlore.dev>
References: <522340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522340#issuecomment-4506125688
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `mpy-utils`: I've opened a PR upstream replacing `fusepy` with `mfusepy` and fetched the patch in the derivation (don't think it will merged upstream, repo seems inactive).
