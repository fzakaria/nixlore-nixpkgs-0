From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: add patch for CVE-2026-1940
Date: Fri, 27 Mar 2026 13:25:19 +0000
Message-ID: <504097.c4142555488@nixpkgs.nixlore.dev>
In-Reply-To: <504097@nixpkgs.nixlore.dev>
References: <504097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504097#issuecomment-4142555488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
source root is gst-plugins-good-1.26.11
setting SOURCE_DATE_EPOCH to timestamp 1773148137 of file "gst-plugins-good-1.26.11/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/i4a057s6far56gdmz4z82dj2j9znc7xg-souploader.diff
patching file ext/soup/gstsouploader.c
applying patch /nix/store/m384dhwy8nl0g540p51h0g8yxzpbnnpv-10903.patch
patching file gst/wavparse/gstwavparse.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file gst/wavparse/gstwavparse.c.rej
patching file gst/wavparse/gstwavparse.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file gst/wavparse/gstwavparse.c.rej
patching file gst/wavparse/gstwavparse.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file gst/wavparse/gstwavparse.c.rej
patching file gst/wavparse/gstwavparse.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file gst/wavparse/gstwavparse.c.rej
patching file gst/wavparse/gstwavparse.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file gst/wavparse/gstwavparse.c.rej
```
