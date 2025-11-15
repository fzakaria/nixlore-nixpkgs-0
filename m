From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: fix build by applying unreleased patch
Date: Sat, 15 Nov 2025 15:52:10 +0000
Message-ID: <461886.c3536615614@nixpkgs.nixlore.dev>
In-Reply-To: <461886@nixpkgs.nixlore.dev>
References: <461886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461886#issuecomment-3536615614
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we should remove the require line instead. We don't need  such strict version restriction.
