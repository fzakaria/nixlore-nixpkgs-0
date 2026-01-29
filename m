From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:30:47 +0000
Message-ID: <485079.c3819178322@nixpkgs.nixlore.dev>
In-Reply-To: <485079@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#issuecomment-3819178322
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for the feedback

> 1. Click [PR / Build / x86_64-linux: shell, docs, lib, tarball (pull_request_target)](https://github.com/NixOS/nixpkgs/actions/runs/21487121552/job/61899375203?pr=485079), scroll to the end, and notice there's a build error in the manual. You'll need to fix that, squash the change, and push the change.

I couldn't find it in the manual, how should I handle this error? Old release notes complain about nonexistent (renamed) option and I think this change needs to appear in new release notes. Any hints?

> 2. The title should be "kanidm: refactor option organization and integrate ssh" (you can drop "nixos/").

Will do.
