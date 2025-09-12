From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluebubbles: pulling non-free dependencies without warning
Date: Fri, 12 Sep 2025 01:46:40 +0000
Message-ID: <441250.c3283345353@nixpkgs.nixlore.dev>
In-Reply-To: <441250@nixpkgs.nixlore.dev>
References: <441250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441250#issuecomment-3283345353
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrCyjaneK Thanks for catching this! Bluebubbles was my first nixpkgs PR, and objectbox was the dependency I had been struggling with when originally packaging (cf. https://github.com/NixOS/nixpkgs/pull/403810 and https://github.com/NixOS/nixpkgs/pull/404147), and was where emaryn stepped in to assist.

Would you mind opening a PR with the provenance / license changes you think make sense?
