From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustedCheckHook: init
Date: Sat, 24 Jan 2026 11:46:41 +0000
Message-ID: <481930.c3794520130@nixpkgs.nixlore.dev>
In-Reply-To: <481930@nixpkgs.nixlore.dev>
References: <481930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481930#issuecomment-3794520130
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there are now two NLua around, .NET Lua and nvim Lua?

There's only one nlua in nixpkgs and it looks like NLua is a C#/.NET library, so it is unlikely to conflict with the luarocks package.
