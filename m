From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Tue, 19 Aug 2025 16:11:22 +0000
Message-ID: <434941.c3201369062@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3201369062
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feedback like this is the reason I ping NixOS/darwin-core instead of NixOS/darwin-maintainers. Do you think NixOS/darwin-maintainers can also give feedbacks like this?

I hope so! Having enough familiarity with the Darwin infrastructure in Nixpkgs and ability to test stuff to help resolve macOS packaging problems is what the team is for :)

(I believe that it is a strict superset of darwin-core, anyway; it just hopefully has a better SLA.)

> In addition, I request darwin Emacs users to review and test this PR in #395169 as an alternative of pinging NixOS/darwin-maintainers. Do you think it is the right action?

I guess that’s an Emacs maintenance decision. For stuff that requires particular Emacs knowledge, it might be best to consult Emacs‐on‐macOS users specifically.
