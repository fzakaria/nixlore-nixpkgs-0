From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 07 Jun 2026 12:57:11 +0000
Message-ID: <487838.r4445127341@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#pullrequestreview-4445127341
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I still like "constructor" as the name for the concept, inside of the derivation "functionName" seems like a fine choice. I'm assuming you're *meaning* to have it show up in the derivation?
