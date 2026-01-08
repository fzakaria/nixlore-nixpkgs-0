From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pcsclite: 2.3.0 -> 2.4.1
Date: Thu, 08 Jan 2026 20:08:58 +0000
Message-ID: <477133.c3725564632@nixpkgs.nixlore.dev>
In-Reply-To: <477133@nixpkgs.nixlore.dev>
References: <477133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477133#issuecomment-3725564632
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The updated package installs systemd service files that refer to a 'pcscd' user. So this PR must update the NixOS module too, or else we'll break pcscd.service. Marking as draft for now.

PR updated/fixed. Ready for review :smiley:
