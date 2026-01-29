From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:40:21 +0000
Message-ID: <485079.r3724130300@nixpkgs.nixlore.dev>
In-Reply-To: <485079@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#pullrequestreview-3724130300
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall I like this idea and think the new options are an improvement. I think we can move forward if we add a dedicated AuthorizedKeysCommandUser user and apply the formatter as-is, ignoring any potential inconsistencies.
