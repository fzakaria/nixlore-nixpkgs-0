From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.click-threading: drop docs dir before check phase
Date: Thu, 09 Jul 2026 20:27:06 +0000
Message-ID: <539806.c4929231783@nixpkgs.nixlore.dev>
In-Reply-To: <539806@nixpkgs.nixlore.dev>
References: <539806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539806#issuecomment-4929231783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we drop click-threading since it isn't used by any leaf package now that https://github.com/NixOS/nixpkgs/pull/539799 is merged?
cc @fabaff
