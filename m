From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/cyberus: handle team with external membership
Date: Sun, 11 Jan 2026 12:39:31 +0000
Message-ID: <478803.c3734500299@nixpkgs.nixlore.dev>
In-Reply-To: <478803@nixpkgs.nixlore.dev>
References: <478803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478803#issuecomment-3734500299
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of a sustainable maintainership model. We'll discuss within Cyberus how to best redistribute the roles here to conform with the expectations.

>  By default, we’ll merge this to drop the team after a week if we don’t hear back from you

I hope this reply is enough to prevent the auto-merge of this draft. We may take a little more than a week to come up with the best approach going forward. Please note, the packages maintained by this team are those the company has a strategic interest in, and therefore provides the resources to do the maintenance. Simply dropping the maintainers isn't going to be helpful. The individuals on this team may also maintain packages out of interest "under another hat". Dropping the team will make this distinction less obvious. Meaning we will want to keep at least the individuals on the package maintainer list, because their employer wants the packages maintained, but they now need to keep track which packages are actually treated as a work responsibility.
