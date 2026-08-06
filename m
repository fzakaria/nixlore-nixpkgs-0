From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ESPHome external_components file:// Scheme Validation Bypass Leading to Remote Code Execution
Date: Thu, 06 Aug 2026 11:32:02 +0000
Message-ID: <549787.c5204089389@nixpkgs.nixlore.dev>
In-Reply-To: <549787@nixpkgs.nixlore.dev>
References: <549787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549787#issuecomment-5204089389
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, this should be fixed by #549709. Question is whether we want to backport ESPHome 2026.7.x since that involves a few more steps.
