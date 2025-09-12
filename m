From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 18:12:34 +0000
Message-ID: <442387.c3286373139@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3286373139
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to create a lot of trouble for backporting with minimal benefit. I'd do this during branch off if at all.
