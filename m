From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: automated login using Setup Keys file
Date: Fri, 03 Oct 2025 13:39:23 +0000
Message-ID: <444291.c3365722583@nixpkgs.nixlore.dev>
In-Reply-To: <444291@nixpkgs.nixlore.dev>
References: <444291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444291#issuecomment-3365722583
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated, tested and cleaned up a bit (that `while` loop was hiding `$setup` update in it's own scope)
