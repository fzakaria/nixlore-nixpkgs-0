From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: 1.11.1 -> 1.11.3
Date: Thu, 19 Feb 2026 15:42:17 +0000
Message-ID: <489845.c3928088989@nixpkgs.nixlore.dev>
In-Reply-To: <489845@nixpkgs.nixlore.dev>
References: <489845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489845#issuecomment-3928088989
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i mean it's all the commits from 1.11.1 to 1.11.3 (including 1.11.2 that we missed), plus there's a lot of other projects who displays their changelogs as just a list of commits, so i suppose it's acceptable tho if u really wanna i can just remove it

It's just I only see two other packages in the whole of nixpkgs doing this, and I wouldn't be surprised if they were doing it wrong. I'm not familiar with what nixpkgs normally does in these situations with intermediate commits to be honest, I'm not even certain that we are supposed to have the version as 1.11.3 or if its meant to be something else. This situation is particularly odd since the author is putting versioned updates on flathub, so we do have a version we know, it's just not on the git, and I don't know the convention for this

It's not my intention to be difficult, and I am appreciative to the time you've put into this PR, I just don't know the convention in this situation and I'd like to get it correct before merging.
