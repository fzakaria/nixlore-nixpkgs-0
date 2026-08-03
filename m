From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valeStyles.microsoft: 0.14.2 -> 0.15.0
Date: Mon, 03 Aug 2026 06:19:38 +0000
Message-ID: <547914.c5162988320@nixpkgs.nixlore.dev>
In-Reply-To: <547914@nixpkgs.nixlore.dev>
References: <547914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547914#issuecomment-5162988320
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've now started getting pinged for review of these styles, presumably since they lie in `pkgs/by-name/va/vale`. I don't mind this, but I'm not very familiar with them. Is a build success indicative of them functioning or do they require additional testing before merge?

It's just a bunch of YAML/JSON, copied over, not tested through built. Could still be malformed, but tbh I wouldn't spent time on it until someone complains.
