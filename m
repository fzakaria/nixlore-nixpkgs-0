From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 16:42:30 +0000
Message-ID: <442388.c3286025080@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286025080
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki Opening with imperative mood instead of present tense is grammatically valid and possibly less ugly than a present tense sentence without a subject.
Note that we also use imperative mood in commit messages, in line with the general Git recommendations. Both a commit and a function describe an action that turns an input state into an output state.

Has this been documented as a documentation guideline?
Grepping "present tense" or "imperative" didn't turn up any relevant results for me.
