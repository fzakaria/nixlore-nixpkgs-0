From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-journal-gateway: remove assertion
Date: Fri, 31 Oct 2025 07:26:28 +0000
Message-ID: <453807.c3471622044@nixpkgs.nixlore.dev>
In-Reply-To: <453807@nixpkgs.nixlore.dev>
References: <453807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453807#issuecomment-3471622044
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #328645, which managed to slip by me in GitHub notifications. Sorry @benhiemer!

Given the discussion that we had in the other PR, I've been convinced this does indeed make sense. And given the PRs are identical, it doesn't much matter to me which one is merged.

As for changing the default, that also seems fine, with a release note. Maybe we merge the other PR and alter this one to do that instead?
