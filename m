From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Sat, 09 May 2026 09:50:44 +0000
Message-ID: <505103.rc3212945210@nixpkgs.nixlore.dev>
In-Reply-To: <505103.rc3201786076@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.rc3201786076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3212945210
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/index.db b/pkgs/test/pnpm/pnpm-fixup-state-db/index.db

I have created a fresh DB to ensure it is unaltered. I ran `pnpm install` with a custom store path in the pnpm_11 test source.
