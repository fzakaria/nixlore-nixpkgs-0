From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.5 -> 2.4.1
Date: Fri, 29 Aug 2025 20:33:17 +0000
Message-ID: <438004.c3238204612@nixpkgs.nixlore.dev>
In-Reply-To: <438004@nixpkgs.nixlore.dev>
References: <438004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438004#issuecomment-3238204612
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nitrokey` already has that dependency, so it should be available transitively and seeing how `nitrokey-app2` builds and runs fine, not sure if we actually need it here as well
