From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Wed, 22 Jul 2026 20:51:16 +0000
Message-ID: <540488.c5051371629@nixpkgs.nixlore.dev>
In-Reply-To: <540488@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#issuecomment-5051371629
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brave-origin is basically just regular brave with some feature flags turned off.
The two update in lock-step, using the same update script, so they can pretty much be treated as one unit for the purposes of updates.
