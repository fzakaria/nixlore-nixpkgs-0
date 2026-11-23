From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 23 Nov 2026 20:13:01 +0000
Message-ID: <585745.c7112744100@nixpkgs.nixlore.dev>
In-Reply-To: <585745@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#issuecomment-7112744100
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR is merged, removed the substitute workaround in the nix code. Also updated the package to the new release containing the fix 0.2.3; tested build, and functionality with hardware tokens works as expected.
