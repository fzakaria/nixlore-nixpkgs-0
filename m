From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.itinerary
Date: Thu, 19 Nov 2026 05:36:03 +0000
Message-ID: <590210.c7000765416@nixpkgs.nixlore.dev>
In-Reply-To: <590210@nixpkgs.nixlore.dev>
References: <590210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590210#issuecomment-7000765416
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fix to staging-next to avoid a big rebuild on master when only a few things are affected, it should be merged soon-ish.
