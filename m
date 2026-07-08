From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Wed, 08 Jul 2026 20:45:48 +0000
Message-ID: <539623.c4919052307@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4919052307
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I had not run the nixosTests.evcc test, I just had `doCheck=true`. I unchecked the test checkboxes, and checked the contrib and LLM policy.

I flashed my BIOS and lost the setting to enable virtualization, so I can't run anything that uses the sandbox at the moment. I'll have to try that later.
