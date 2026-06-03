From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.21 -> 2.7.7
Date: Wed, 03 Jun 2026 21:02:08 +0000
Message-ID: <507810.c4616687254@nixpkgs.nixlore.dev>
In-Reply-To: <507810@nixpkgs.nixlore.dev>
References: <507810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507810#issuecomment-4616687254
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR handles the following (still unpublished as CVEs) advisories:

 - https://community.openvpn.net/Security%20Announcements/CVE-2026-35058 (CVE-2026-35058)
 - https://community.openvpn.net/Security%20Announcements/CVE-2026-40215 (CVE-2026-40215)

For the 2.6 branch, it would be handled by 2.6.20:

 - https://community.openvpn.net/ReleaseHistory#openvpn-2620-released-22-april-2026
