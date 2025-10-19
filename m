From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: disable update check
Date: Sun, 19 Oct 2025 09:44:11 +0000
Message-ID: <447305.c3419527725@nixpkgs.nixlore.dev>
In-Reply-To: <447305@nixpkgs.nixlore.dev>
References: <447305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447305#issuecomment-3419527725
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Especially if the upstream does not want this changes, we should not include this PR as a packaging patch.
If you want this hack for your particular use case, consider using an override for you configuration.
