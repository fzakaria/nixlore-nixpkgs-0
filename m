From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix nmbd crash by disabling strictflexarrays1 hardening
Date: Sun, 29 Mar 2026 19:50:55 +0000
Message-ID: <504784.c4150965357@nixpkgs.nixlore.dev>
In-Reply-To: <504784@nixpkgs.nixlore.dev>
References: <504784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504784#issuecomment-4150965357
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup https://github.com/samba-team/samba/blob/44b1df8ec733c652a65e304dab32d7f4bbe37c14/source3/nmbd/nmbd.h#L212
