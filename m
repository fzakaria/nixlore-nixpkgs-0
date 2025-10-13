From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 18:26:44 +0000
Message-ID: <442387.c3398612732@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3398612732
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have an idea, what if we introduce lib.boolToYESNO too? 12 possible usages so far but i think it doesn't hurt anything and helps a little with readability
