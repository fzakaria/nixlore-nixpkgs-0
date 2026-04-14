From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: add nushell-integration test
Date: Tue, 14 Apr 2026 14:13:48 +0000
Message-ID: <500432.c4244570469@nixpkgs.nixlore.dev>
In-Reply-To: <500432@nixpkgs.nixlore.dev>
References: <500432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500432#issuecomment-4244570469
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wouldn't it be better to add these tests upstream atuin intead of nixpkgs ?
Also this is just sourcing the file, it can catch syntax errors, but wouldn't catch functional issues such as atuinsh/atuin#3308
