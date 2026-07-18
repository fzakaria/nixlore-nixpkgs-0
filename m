From: "Nicolas5241" <Nicolas5241@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Sat, 18 Jul 2026 23:05:31 +0000
Message-ID: <536972.c5013275159@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-5013275159
X-GitHub-Login: Nicolas5241
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building atlauncher from nixpkgs fixes this, and trying to run the prebuilt jar for the version in nixpkgs unstable (which is now outdated) ends up with the same issue, so this should be fixed by just updating the version in unstable
