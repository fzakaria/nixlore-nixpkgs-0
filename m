From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport 519768 to release 25.11
Date: Wed, 20 May 2026 17:50:51 +0000
Message-ID: <522311.c4501068975@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311#issuecomment-4501068975
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conflict was due to c4e70c2a597cc48ad8dc0fdb83646c0c0cadd0ab not being backported.  I decided to keep the fix when resolving it.
