From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Fri, 12 Jun 2026 04:04:10 +0000
Message-ID: <530106.r4482324928@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#pullrequestreview-4482324928
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry about the noise. I ran the NixOS VM tests on this PR and they pass. The above review results are of this PR.

I have an open PR to refactor the tests and add a new test for polkit using `pkexec`. Created a new PR (#530915) with your changes on top of my changes and they pass there as well.

Reviewed-by: thefossguy <thefossguy@users.noreply.github.com>
