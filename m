From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {encfs, gencfsm}: drop
Date: Fri, 05 Jun 2026 15:23:40 +0000
Message-ID: <528462.c4633053263@nixpkgs.nixlore.dev>
In-Reply-To: <528462@nixpkgs.nixlore.dev>
References: <528462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528462#issuecomment-4633053263
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plasma-vault can build without encfs, and modern versions exclusively use gocryptfs for new vaults. However, this may render older vaults inaccessible.

is it something you would like to keep? how old are the vaults in question?
