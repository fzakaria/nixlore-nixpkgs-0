From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 4.6.1-stable -> 4.6.2-stable
Date: Thu, 02 Apr 2026 18:15:51 +0000
Message-ID: <506062.c4179607441@nixpkgs.nixlore.dev>
In-Reply-To: <506062@nixpkgs.nixlore.dev>
References: <506062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506062#issuecomment-4179607441
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests appear to be broken.  Did the update script complete?

```
error: hash mismatch in fixed-output derivation '/nix/store/l06xvw1hzvfhkbzdx5glcqjm3lafziz3-Godot_v4.6.2-stable_mono_export_templates.tpz.drv':
         specified: sha256-V5JmHtCJVQNX4OEJVK9pWEa+CjLtdJT6QKAAnjtaPqk=
            got:    sha256-Ts9y+vdvluAQ0Wbdu+Pw+459+WMygmZqOpr9TuPgDn0=
```
