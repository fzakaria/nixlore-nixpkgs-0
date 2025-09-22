From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Mon, 22 Sep 2025 23:40:23 +0000
Message-ID: <445315.c3321902509@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3321902509
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite familiar with things needs to be done here. Is there any extra effort I need to check before submit this pull request?

It is generally recommended to check by building it after an update. I believe it is also buildable by a gh bot command but I'm not sure how. 

For now, I'll check if this runs on aarch64-darwin. This commit seems good to me.
