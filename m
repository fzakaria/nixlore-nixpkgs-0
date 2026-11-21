From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: enable structuredAttrs
Date: Sat, 21 Nov 2026 15:46:11 +0000
Message-ID: <590956.c7065128819@nixpkgs.nixlore.dev>
In-Reply-To: <590956@nixpkgs.nixlore.dev>
References: <590956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590956#issuecomment-7065128819
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but I would put it next to strictDeps
> 
> I've never understood this sentiment, but I've moved it.

They're the same type of var which affect the stdenv itself, and they're both booleans.
