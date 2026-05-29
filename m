From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Fri, 29 May 2026 05:12:01 +0000
Message-ID: <524225.c4570859325@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#issuecomment-4570859325
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found an issue - the sandbox is broken. Essentially the same issue I've found in Antigravity IDE in https://github.com/NixOS/nixpkgs/pull/522168#issuecomment-4570569778 and the fix is also the same. Fixed in https://github.com/NixOS/nixpkgs/pull/524225/changes/7b88d0ff0614b0e91c1b56c17297ee9ac75be84c
