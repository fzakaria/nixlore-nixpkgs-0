From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: S3 SSE-C Encryption Key Exposed in Plaintext via Config Endpoint (CVE-2025-41118 Pattern)
Date: Fri, 27 Mar 2026 11:50:56 +0000
Message-ID: <504045.c4142055988@nixpkgs.nixlore.dev>
In-Reply-To: <504045@nixpkgs.nixlore.dev>
References: <504045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504045#issuecomment-4142055988
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse also, it seems like the tracker doesn't match the advisory in which versions are affected?
The [advisory](https://grafana.com/security/security-advisories/cve-2026-28377/) states
> Fixed Versions: >=2.10.3

 while the tracker says 

> Affected products Tempo == 2.10.3
