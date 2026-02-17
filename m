From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 17 Feb 2026 01:53:04 +0000
Message-ID: <471684.c3911492731@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3911492731
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: our build of websurfx does not have the redis-cache feature enabled, thus the entire redis dance is unnecessary.
