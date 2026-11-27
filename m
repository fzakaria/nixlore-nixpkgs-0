From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffiReal: 3.8.0 -> 3.8.1
Date: Fri, 27 Nov 2026 23:22:28 +0000
Message-ID: <588820.c7230090979@nixpkgs.nixlore.dev>
In-Reply-To: <588820@nixpkgs.nixlore.dev>
References: <588820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588820#issuecomment-7230090979
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks libffi on loongarch64-linux. https://github.com/libffi/libffi/pull/1083 might be a fix.
