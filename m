From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Wed, 22 Jul 2026 07:44:58 +0000
Message-ID: <538641.c5043236503@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#issuecomment-5043236503
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As i said in https://github.com/libsdl-org/SDL/pull/15938#issuecomment-5043191028, i believe we need to make an effort to not misrepresent upstream. Merging patches downstream which were created using questionable methods is a liability i am not willing to take on. Yes, indeed this is not a technical concern, but it is still a *valid* concern. Following upstream response, i will be removing my blocking review on this PR, but i have no intention of further reviewing/merging LLM generated patches. If you want this merged, find someone who is willing to interact with those tools.
