From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:41:58 +0000
Message-ID: <589077.rc4588601950@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588521897@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588521897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4588601950
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +A few reactions without an approval from a committer are not consensus.
> +A decision that counted only the people who were awake that day is not consensus.
> +The people who live with the decision, and the people who own the area, must be part of it.
> +
> +> [!NOTE]
> +> A position does not give authority over a disputed technical decision.
> +> This includes a position in the Steering Committee, in a team, and in the commit-bit delegation.
> +> Commit access is delegated trust to make changes that the project accepts.

I agree, but as written, arguably/pedantically, 'package maintainer' is a position that would therefore grant no authority. I think the wording as it stands needs changing.
