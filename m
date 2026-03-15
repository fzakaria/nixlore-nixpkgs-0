From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Sun, 15 Mar 2026 16:01:16 +0000
Message-ID: <500021.c4063284842@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4063284842
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can design the abstraction around per project checkout+version no problem. I looked around and it appears that the hydra limit is about 4GB now so idk. I like the simplicity of the monorepo benefits but I don't know how real that AMD repo size issue is.
