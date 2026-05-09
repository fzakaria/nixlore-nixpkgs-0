From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add _class=nixosTest to example code
Date: Sat, 09 May 2026 13:31:52 +0000
Message-ID: <518390.r4257839531@nixpkgs.nixlore.dev>
In-Reply-To: <518390@nixpkgs.nixlore.dev>
References: <518390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518390#pullrequestreview-4257839531
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the NixOS manual’s “Writing Tests” section to make the module class used by NixOS test modules explicit in the introductory example, helping readers distinguish test modules from regular NixOS modules.

**Changes:**
- Add `_class = "nixosTest";` (with a short explanatory comment) to the example test module structure shown at the start of the section.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
