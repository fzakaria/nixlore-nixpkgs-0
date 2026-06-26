From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Fri, 26 Jun 2026 10:20:59 +0000
Message-ID: <512268.c4808649731@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#issuecomment-4808649731
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly so, I've been chatting with @RaitoBezarius recently about the question whether/not this is a good idea and he signalled it's likely fine and the easiest solution for the time being, so I proposed https://gerrit.lix.systems/c/lix/+/5711 to the Lix project. Let's see how that goes.
