From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragit: init at 0.4.5
Date: Fri, 16 Jan 2026 08:45:31 +0000
Message-ID: <479829.c3758802063@nixpkgs.nixlore.dev>
In-Reply-To: <479829@nixpkgs.nixlore.dev>
References: <479829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479829#issuecomment-3758802063
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the tag (and changelog) were fine before the force push.

Thanks for spotting that @gaelj 🙏 while polishing the derivation I threw away the "v" prefix on the tag, it still built on my end, because of the cached hash gotcha'.
