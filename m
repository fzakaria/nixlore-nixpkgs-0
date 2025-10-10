From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 21:32:38 +0000
Message-ID: <450570.c3392361092@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3392361092
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, I don't want to participate in the edit war on github. I will say that this authoritative behavior of just re-closing worries me deeply, but other than the original participants, I have faith in the rest of the community to draw the right conclusions, so I'll lay off of this.

---

In the meantime, I'll use this comment to collect actually constructive feedback and suggestions:

- Arian on Matrix suggested: "Can't we make cmake3 an alias of cmake4 that injects the CMAKE_MINIMUM_REQUIRED_VERSION env var in a setup hook?"
