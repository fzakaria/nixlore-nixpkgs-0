From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Tue, 24 Feb 2026 06:32:32 +0000
Message-ID: <475998.c3949537408@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3949537408
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just cross compile from a pure bootstrap platform and say, well, you need multiple types of builders if it isn't cached?

I don't see why not.
