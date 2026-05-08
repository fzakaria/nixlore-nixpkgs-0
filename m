From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gwenhywfar,libchipcard,aqbanking: migrate to by-name, add updateScript
Date: Fri, 08 May 2026 10:40:32 +0000
Message-ID: <517721.r4251558335@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721#pullrequestreview-4251558335
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor nits about the update script. The script could even be more shortened but I'm stopping here since it's just an updater script after all. Feel free to ignore the nits.

However could we maybe DRY the updater-scripts to just a single one?

Other than that, LGTM.
