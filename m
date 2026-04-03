From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Fri, 03 Apr 2026 17:44:55 +0000
Message-ID: <501591.r4056615190@nixpkgs.nixlore.dev>
In-Reply-To: <501591@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#pullrequestreview-4056615190
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested Simply Love and Digital Dance, windowed and fullscreen.

The only problems is that it still shows there is an update because apparently 1.2.1 is newer than what it sees as 1.2.1-beta-unknown.

https://github.com/user-attachments/assets/085c1bb1-bbc9-4c60-b102-9697ca44a0a0

https://github.com/user-attachments/assets/6513da4b-5176-4b1a-82f8-4327a62fd870

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501591`
Commit: `a99dd57561fd28235f7cde165c21ba7c518c486f`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- itgmania
- itgmaniaPackages.arrowcloud-theme
- itgmaniaPackages.digital-dance
- itgmaniaPackages.itg2-sm5
- itgmaniaPackages.itg3encore
- itgmaniaPackages.itgmania-unwrapped
- itgmaniaPackages.zmod-simply-love

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
