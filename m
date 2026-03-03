From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Tue, 03 Mar 2026 10:48:09 +0000
Message-ID: <494567.c3990184403@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-3990184403
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also seems to work
> zlib.override { static = false; }

worth including in #490999?
