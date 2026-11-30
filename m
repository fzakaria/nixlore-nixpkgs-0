From: "franco-ruggeri" <franco-ruggeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.184
Date: Mon, 30 Nov 2026 23:12:51 +0000
Message-ID: <511317.c7294848839@nixpkgs.nixlore.dev>
In-Reply-To: <511317@nixpkgs.nixlore.dev>
References: <511317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511317#issuecomment-7294848839
X-GitHub-Login: franco-ruggeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm also interested in getting this merged: I currently use the upstream flake, which means rebuilding workmux from source on every flake update.

@sei40kr are you still planning to update this (latest upstream is v0.1.285, plus the `installAgentSkills` suggestion)? If not, would it be OK for @IdoKendo, who offered in October, to take it over in a new PR? Alternatively, could a committer merge it as is and leave the bump and `installAgentSkills` for a follow-up?
