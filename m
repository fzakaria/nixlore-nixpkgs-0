From: "remyvv" <remyvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.24.8 -> 1.24.10
Date: Thu, 13 Nov 2025 19:54:34 +0000
Message-ID: <458450.c3529478277@nixpkgs.nixlore.dev>
In-Reply-To: <458450@nixpkgs.nixlore.dev>
References: <458450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458450#issuecomment-3529478277
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mathmul,

Thanks for the interest in the ddev package.
Please refer to the nix-channel documentation (specifically the update process) for a detailed description about how these updates end up in a channel (or in your case a branch you use as flake-input): https://wiki.nixos.org/wiki/Channel_branches#Internal_channel_update_process

Hint: There are trackers you can use to monitor the status of a particular PR. 
For this PR: https://nixpkgs-tracker.ocfox.me/?pr=458450 / https://nixpk.gs/pr-tracker.html?pr=458450
These pages shows which branches have already received the package update.
