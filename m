From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.supabase_supabase: init at 1.11.1
Date: Wed, 11 Nov 2026 13:12:17 +0000
Message-ID: <586705.rc4538295327@nixpkgs.nixlore.dev>
In-Reply-To: <586705.patch.70709a6bc9a5@nixpkgs.nixlore.dev>
References: <586705@nixpkgs.nixlore.dev> <586705.patch.70709a6bc9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586705#discussion_r4538295327
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1263,6 +1263,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-h3hQfJsyvq6yv/sQAjA+9kPHHrejaF+NyBHFdchLHoA="
>    },
> +  "supabase": {

```suggestion
  "supabase_supabase": {
```
