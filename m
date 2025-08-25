From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix links in module documentation
Date: Mon, 25 Aug 2025 18:35:59 +0000
Message-ID: <436820.c3221334729@nixpkgs.nixlore.dev>
In-Reply-To: <436820@nixpkgs.nixlore.dev>
References: <436820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436820#issuecomment-3221334729
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm clueless and don't know about that `<https:/...>` syntax, but if it's legit, then the changes LGTM.

The `<url>` syntax is a markdown specific thing, links will remain plaintext without it unless they are in `[the fancy link syntax](https://example.com)` of course.
