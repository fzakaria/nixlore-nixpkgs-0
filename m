From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] home-assistant: 2026.1.2 -> 2026.1.3
Date: Sat, 24 Jan 2026 01:44:48 +0000
Message-ID: <483194.c3793380887@nixpkgs.nixlore.dev>
In-Reply-To: <483194@nixpkgs.nixlore.dev>
References: <483194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793380887
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I make home-assistant exempt from the mass-rebuild check (as long as it's under, like, 1500 rebuilds)? I see these have been merged to master recently, and the rebuilds being >1000 isn't new.
