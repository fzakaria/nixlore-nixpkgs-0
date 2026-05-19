From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 19:12:24 +0000
Message-ID: <522004.c4491166076@nixpkgs.nixlore.dev>
In-Reply-To: <522004@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#issuecomment-4491166076
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, runs, LGTM!

Sorry to run you through the ringer there. But good job, and nice first PR :)

One note, the formatting requirements are enforced by the lint workflow.
nixpkgs has an official formatter (https://github.com/NixOS/nixfmt), it's usually a good idea to run it on the files you modify before you commit them to nixpkgs.

What happens next:
I'm just a maintainer like you, we have to wait for a committer to come along and merge this PR now which can sometimes take a while (especially right now because of the NixOS 26.05 release window)
