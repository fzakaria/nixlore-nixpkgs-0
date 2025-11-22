From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 18:52:42 +0000
Message-ID: <464046.c3566965507@nixpkgs.nixlore.dev>
In-Reply-To: <464046@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#issuecomment-3566965507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for looking at this. It's really annoying that I don't get a notification for the bot failure anymore. GitHub used to send this to whoever touched the scheduled workflow last, but it doesn't anymore, apparently. We might need something that posts a comment about the error in a tracking issue, so that the CI team can follow that issue for notifications or so... but that's out of scope here.
