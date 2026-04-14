From: "martonivan" <martonivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 18.9.0 -> 18.10.1
Date: Tue, 14 Apr 2026 13:09:10 +0000
Message-ID: <509854.c4244121346@nixpkgs.nixlore.dev>
In-Reply-To: <509854@nixpkgs.nixlore.dev>
References: <509854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509854#issuecomment-4244121346
X-GitHub-Login: martonivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When prioritizing this MR, please consider that Gitlab seems to have a breaking change between 18.9 and 18.10 and the already upgraded Gitlab servers cannot run (some) tasks with gitlab-runners on version 18.9.0.
