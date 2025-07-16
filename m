From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 18:23:08 +0000
Message-ID: <425831.c3079773781@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3079773781
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm aware of the template limitation - that wasn't how I imagined it. I can make a mockup if people are interested.

Absolutely, but as you say, this might be better off in a separate issue as it's not related to this PR.

> Anyways, that wasn't really the point of my comment. I feel like none of this work has been synchronized. You essentially blocked my PR, which aimed to make a small change to improve the status quo. I don't think we have to block an incremental change in favor of what's essentially a complete rewrite.

To be clear, I did **not** block your PR. When I block a PR, I use "request changes" for the review type, which I did not do. I left my opinion on the PR, not more.

(note that you *did* "request changes" here, which is the most blocking thing you can do)

> This PR also makes controversial changes that SHOULD be discussed in-depth. I don't feel that my review comments were "out of scope", when each comment was addressing a direct part of the template. It comes across as a little dismissive.

Yeah, I didn't explain this ~well~at all. I strongly believe that almost all changes in this PR are pretty much non-controversial. My intent is to back out any changes that become controversial and either let them go or put them in a separate PR - to advance this PR quickly enough for others to actually work with this as a base.

That means that anything that is controversial is out of scope for me. Anything that is not "shorten the template, while keeping the basic message and items intact" is out of scope for me. Here, not elsewhere.

> I'd like to discuss this further on an issue, or on Matrix. I think this work needs to be collaborative to get out the door.

I'm not sure what "this" refers to:
- The template in general? I'm not sure about that. We have multiple different proposal how to make changes to it, but they are mostly orthogonal or maybe building on each other, but not contradicting (in principle).
- About the changes in this PR? No, the PR is exactly the right place to discuss these.
- About your idea of "selecting the kind of PR"? That should certainly be discussed elsewhere, because it's not really related to this PR. Issue would be great.
