From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable enableDefaultPie when !hasSharedLibraries
Date: Wed, 22 Oct 2025 13:30:37 +0000
Message-ID: <452791.c3432377861@nixpkgs.nixlore.dev>
In-Reply-To: <452791@nixpkgs.nixlore.dev>
References: <452791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452791#issuecomment-3432377861
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we don't know very much so far about _why_ this breaks on mmixware but not on other static platforms?
