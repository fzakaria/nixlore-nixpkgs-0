From: "66Ton99" <66Ton99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nerdctl: enable darwin and fix default data-root permission issue
Date: Thu, 09 Apr 2026 23:23:23 +0000
Message-ID: <508463.c4218449211@nixpkgs.nixlore.dev>
In-Reply-To: <508463@nixpkgs.nixlore.dev>
References: <508463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508463#issuecomment-4218449211
X-GitHub-Login: 66Ton99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related upstream/downstream work:
- containerd/nerdctl PR: https://github.com/containerd/nerdctl/pull/4842 (Darwin default data-root fix)

Once the upstream nerdctl change lands and is released, this nixpkgs change can be simplified accordingly.
