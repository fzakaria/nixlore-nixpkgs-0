From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord packages now depend on insecure OpenSSL 1.1
Date: Thu, 30 Apr 2026 19:46:27 +0000
Message-ID: <513122.c4355662459@nixpkgs.nixlore.dev>
In-Reply-To: <513122@nixpkgs.nixlore.dev>
References: <513122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513122#issuecomment-4355662459
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @coral-discord, glad to see you here! I’m also glad to hear the OpenSSL 1.1 dependency is just leftover code. In that case, this issue is already half-solved. I'll wait for that version to be officially released and land in nixpkgs, then close this issue.

From the NixOS side, the only thing we really need to adapt to the new update flow is a way to pin versions. Thanks a lot for stopping by, and best wishes to you and the team!
