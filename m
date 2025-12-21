From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix build with gpgme 2
Date: Sun, 21 Dec 2025 11:02:48 +0000
Message-ID: <472779.c3678692100@nixpkgs.nixlore.dev>
In-Reply-To: <472779@nixpkgs.nixlore.dev>
References: <472779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472779#issuecomment-3678692100
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: output '/nix/store/3l6xch9qfmav1s5ax1gpmx48nrl7bb0v-libreoffice-25.2.6.2' is not allowed to refer to the following paths:
         /nix/store/095kn0l897n4j38qcwb3ily78ybbq9wp-gpgme-2.0.1-dev
         /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev
         /nix/store/srnvjrr38j7xmpcmjpndd6mw31lsfjrl-zlib-1.3.1-dev
```
