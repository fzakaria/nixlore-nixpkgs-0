From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] gdm: fix CVE-2026-133445
Date: Sat, 28 Nov 2026 22:09:01 +0000
Message-ID: <594398.r6100289945@nixpkgs.nixlore.dev>
In-Reply-To: <594398@nixpkgs.nixlore.dev>
References: <594398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594398#pullrequestreview-6100289945
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change LGTM, patches are correct
- Tested basic gdm functionality in a VM, including user switching and autologin. I lack a way currently to test fingerprint & smartcard login and time to set that up.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
