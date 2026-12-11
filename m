Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020848;
	b=1WrEDA3r5KvLeC7A0cJomZCDEfrBoXmXGK9lTZr14pkgqjSCAn+AoHhmFzjgfFkmyOaq
	 uNxXYnUPf2qhbI9sYr0x6UDWeJFPChYoq4kE5DFa8Melhw8aEtkeaKqfwRE5pjWBWNfOy
	 jfOknxFJyJb+euPZbYPpZ2WXBte6uCnjRySgF1bE+xOxpZ0kYHPhqvLOhDZAbb6801ZnB
	 aiUoSHZBPGbB4f02WwbDpODx3jl/AmuNgaWDvGgrxKQDm2M1O8waolQSSRPJuAT7e7eMs
	 vuGS3wrgcx/3i8mNpqkWqjabKrds2cAQWakLcVBmD1IGgqgLjUQZil1lxiRkjlWqLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JiQTReJ9A4H4CMrW6tHke1g9sbPppQPNJql+G6vcuP8=;
	b=YJc9Zsy4qkCznqxekFBDCLM+YbWgkDH65KPh20ORzWkSM7RymxaJkMK789ym8t9VPKov
	 9MxluTC0/6choeODLElUvU3CV839w5Z6qhDO+yrgGH35SR5/SpcV+o5ZYJWdy/ZrhO/pv
	 DRzo+wUiwK20UVQRND0hrwhgq4ER+WQUxVQENb3LkBZUSoCm5bStFwc9RXucJW/vuJh3e
	 Jiu76wmPfgbCwKxug6kmX5Aiut8m0BqfBvuHdSTdIdE1Vlrjmq/SnFVDCRwpxkXPv/zse
	 FHmHoRbadmpNsNNEctm63PoCVctZaKKMj2PNMMofWap9BdYn1HcL2nrNc9NspRM12+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz99LIoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35332606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 20:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz99LIoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B6C1F01562;
	Fri, 11 Dec 2026 20:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020847;
	bh=JiQTReJ9A4H4CMrW6tHke1g9sbPppQPNJql+G6vcuP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fz99LIoeEVE8rPEpdsYzEloBhr3ubJyOl08fG3A8ESnsYRzvIbOYWJfyrhhV4ESvr
	 q/Na6/BQCquKSzoRW9XObmdAFwe1LVQhTRlsqEiVSUk88XAy05gaxc7jv9tRP1GR5D
	 QFpeqsDEK1vGDIH9W6dpE8OexM+BM2kLflm8rwh7hchJIfRXqchIK7MW6UYzYiAHo9
	 WbhopH/Ih/aoeL9/E5CNispcxvCr95SSIW5O5NjpiUnha8Z8J5ij4eeAUTxFQGztHz
	 UUX80E6ll5pty1VpWzipyO5I2zihf3d4MSHqQw+WTQNPhTuj5dck90vxUy3K90M0Sy
	 87V6SrUiT5c7Q==
Message-ID: <sashiko-outbox-264524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf pmu-events: Replace backup filename filters with
 git warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211201727.3622792-1-irogers@google.com>
References: <20261211201727.3622792-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:27:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf pmu-events: _warn_untracked_files() filter diverges from
  scan_arch_tree()
- [Low] perf pmu-events: dotted dirs break C table names in
  file_name_to_table_name()
--

commit 120f1758de888624936dde7028ebd602b9f08f91
Author: Ian Rogers <irogers@google.com>

perf pmu-events: Replace backup filename filters with git warning

This commit removes the backup-filename and dotted-directory filters from
metric.py and tools/perf/pmu-events/Build, and adds _warn_untracked_files()
in jevents.py to warn on stderr when untracked JSON or CSV files are present
in a git worktree.

Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e90=
3770b198@linaro.org/

> diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jev=
ents.py
> index cd32867797994..5298223c776f8 100755
> --- a/tools/perf/pmu-events/jevents.py
> +++ b/tools/perf/pmu-events/jevents.py

[ ... ]

> @@ -92,6 +93,46 @@ _valid_keys: Set[str] =3D {
>  }
> =20
> =20
> +def _warn_untracked_files(starting_dir: str, archs: Sequence[str]) -> No=
ne:

[ ... ]

> +  untracked =3D []
> +  for raw in result.stdout.split(b'\0'):
> +    if not raw:
> +      continue
> +    rel =3D raw.decode('utf-8', errors=3D'replace')
> +    parts =3D rel.split('/')
> +    if any(not metric.IsValidDirName(p) for p in parts[:-1]):
> +      continue
> +    filename =3D parts[-1]
> +    if (metric.IsValidJsonFilename(filename, skip_generated=3DTrue) or
> +        (not filename.startswith('.') and filename.endswith('.csv'))):
> +      untracked.append(rel)

[Severity: Low]
Can _warn_untracked_files() diverge from what scan_arch_tree() actually
includes in pmu-events.c?

Unlike scan_arch_tree(), this loop does not check the 4-level directory
depth cap or _parents_match_model(..., _args.model), so building with a
specific model such as JEVENTS_MODEL=3Dskylake falsely warns about untracked
files under other models.

It also omits an os.path.isfile() check, so non-hidden dangling symlinks
reported by git ls-files trigger false warnings even though
scan_arch_tree() skips them.

Finally, hardcoding skip_generated=3DTrue suppresses warnings for untracked
GENERATED_JSON_NAMES files when jevents.py runs without --gen-dir, where
main() sets skip_src_generated =3D bool(_args.gen_dir) and includes them.

[ ... ]

> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metr=
ic.py
> index 3328675a1fb0f..7d6bd437a2209 100644
> --- a/tools/perf/pmu-events/metric.py
> +++ b/tools/perf/pmu-events/metric.py
> @@ -21,27 +21,20 @@ GENERATED_JSON_NAMES =3D frozenset({
>      'extra-metricgroups.json',
>  })
> =20
> -# Backup files created by git mergetool end in .json and would otherwise=
 look
> -# like valid topic tables.
> -_MERGETOOL_BACKUP_RE =3D re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\=
.json$')
> -
> =20
>  def IsValidDirName(name: str) -> bool:
>    """Return True if a directory under arch/ should be traversed."""
> -  return bool(name) and '.' not in name
> +  return bool(name) and not name.startswith('.')

[Severity: Low]
Will allowing internal dots in IsValidDirName() produce invalid C
identifiers in pmu-events.c?

scan_arch_tree() now traverses directories such as x86/skylake.bak/ and
passes their names to file_name_to_table_name() in jevents.py, which only
replaces '-' with '_'.  The emitted table declarations keep the dots (such
as pmu_events__skylake.bak[]) and fail compilation of pmu-events.o.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211201727.3622=
792-1-irogers@google.com?part=3D1
