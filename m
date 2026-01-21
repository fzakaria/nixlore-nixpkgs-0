From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stract: fix build
Date: Wed, 21 Jan 2026 14:28:12 +0000
Message-ID: <482197.c3778423557@nixpkgs.nixlore.dev>
In-Reply-To: <482197@nixpkgs.nixlore.dev>
References: <482197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482197#issuecomment-3778423557
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-ran the tests again on darwin with the sandbox off and that does indeed make lots of the previous errors pass, but there's still[ one failing](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21210641845/job/61017985742#step:6:2765).
