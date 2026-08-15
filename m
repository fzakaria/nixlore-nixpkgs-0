From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-notify_push: 1.3.5 -> 1.4.0
Date: Sat, 15 Aug 2026 10:13:55 +0000
Message-ID: <552014.c5301768393@nixpkgs.nixlore.dev>
In-Reply-To: <552014@nixpkgs.nixlore.dev>
References: <552014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552014#issuecomment-5301768393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just cherry-picked this commit on top of unstable to verify it still works and for my setup it does:

```
nextcloud-app-notify_push: 1.3.5 → 1.4.0, 200.1 KiB
notify_push: 1.3.5 → 1.4.0, 57.5 KiB
```

If you have a good idea how to prevent similar errors in the future, feel free to drop a PR.
