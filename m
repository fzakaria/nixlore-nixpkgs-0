From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] matrix-synapse: 1.146.0 -> 1.147.1
Date: Mon, 16 Feb 2026 15:00:18 +0000
Message-ID: <490139.c3908948387@nixpkgs.nixlore.dev>
In-Reply-To: <490139@nixpkgs.nixlore.dev>
References: <490139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490139#issuecomment-3908948387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Block federation requests and events authenticated using a known insecure signing key. See [CVE-2026-24044](https://www.cve.org/CVERecord?id=CVE-2026-24044) / [ELEMENTSEC-2025-1670](https://github.com/element-hq/ess-helm/security/advisories/GHSA-qwcj-h6m8-vp6q). (https://github.com/element-hq/synapse/issues/19459)
