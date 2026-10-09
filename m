From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] knot-dns: 3.5.8 -> 3.5.9
Date: Fri, 09 Oct 2026 09:57:12 +0000
Message-ID: <572072.r5468552075@nixpkgs.nixlore.dev>
In-Reply-To: <572072@nixpkgs.nixlore.dev>
References: <572072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572072#pullrequestreview-5468552075
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, LGTM :)

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/572072
--------- Report for 'aarch64-linux' ---------
1 test built:
nixosTests.knot

7 packages built:
knot-dns python314Packages.libknot python313Packages.libknot knot-resolver_5 knot-resolver_6 prometheus-knot-exporter knot-resolver-manager_6

--------- Report for 'x86_64-linux' ---------
1 test built:
nixosTests.knot

7 packages built:
knot-dns knot-resolver_5 knot-resolver_6 knot-resolver-manager_6 prometheus-knot-exporter python313Packages.libknot python314Packages.libknot
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
