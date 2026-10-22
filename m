From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver_6: 6.5.0 -> 6.5.1
Date: Thu, 22 Oct 2026 19:52:24 +0000
Message-ID: <577245.c6349892591@nixpkgs.nixlore.dev>
In-Reply-To: <577245@nixpkgs.nixlore.dev>
References: <577245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577245#issuecomment-6349892591
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is failing due to sandbox stuff: `knot-resolver_6> [net   ] bind to '127.0.0.1@14772' (TCP): Function not implemented`
