From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python puccinialin package
Date: Mon, 13 Oct 2025 04:10:25 +0000
Message-ID: <451540.c3395792185@nixpkgs.nixlore.dev>
In-Reply-To: <451540@nixpkgs.nixlore.dev>
References: <451540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451540#issuecomment-3395792185
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! 👋 Thanks for your contribution.

I noticed there are three duplicate PRs: #451540, #451542, and #451545 — each one includes the previous one.
Could you please close #451540 (since it’s a dependency of #451542), rename #451542 to `python3Packages.impit: init at 0.7.1`, and cherry-pick #451545 into a new branch?
