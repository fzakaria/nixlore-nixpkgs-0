From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Mon, 13 Oct 2025 12:10:13 +0000
Message-ID: <445213.c3397262226@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3397262226
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I raised this in the Infrastructure room a while ago. There was a certain point at which this started happening, failures are flaky and usually disappear on restart. I think @nh2 looked into the `text file busy` issue at some point, but didn't really come to a conclusion nor did I. I also haven't been able to reproduce it.
