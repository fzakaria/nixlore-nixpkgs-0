From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 16:17:36 +0000
Message-ID: <473054.c3682780451@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3682780451
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WDYT? I'm new to contributing anything major to nixpkgs, so I do really appreciate the feedback.

You just invalidate hash (`hash = "";`) and rebuild the package, see if it changes
