From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualization/ec2: add IPv6 IMDS fetch capability
Date: Sat, 07 Feb 2026 13:18:57 +0000
Message-ID: <476897.c3864500940@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897#issuecomment-3864500940
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I have yet to find the time to test this. It's been very busy at work and I maintain the AMIs for my employer.  I have not been able to find time to have a look at this yet.

Were you able to successfully build an AMI with this and boot it on an IPv6-only instance?

If not; the instructions are here (and pretty detailed): https://github.com/nixos/amis

Seeing a report of that working end to end would be useful.   Bash has the terrible property of looking correct but breaking when you stare at it too long so I really want this tested end to end.

Unfortunately. I need to find time to do that. Which has been sparse.
