Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273939;
	b=vRCdu35yfasxHsCN6imshB5ObV1ki9otoAYbk8LV5dim55CN4DURt4E89dPLGrGAgoFB
	 w8sfcmSIKmqC2k8ESPo3Pf2RxNAlygNycXsFizzHrgIeCmC8CPHHWs9UzkTbfGmFnp/t1
	 EQu/rcWz4UKEjxhcgZp95C67btqnKXPHvpqXI+6uPla0nzg3MpVsy29Unkit0oNFMyahS
	 8iaSBG2sTWIvEVkupDvHHdUBFZYnCFOOEkBf5wsVb2RV0zC4u83kjHZwcqEYdj5oVOJhe
	 Iqw64ebbDZTfV5CsXB75FKhxUuYldxA8ilec1IILzeB2UuXjAKLWj9n+6yL9KcZHEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/J6AtDM13euZLbLOv2N3NtsZIY4ZQQBiOhj4qDX0xKA=;
	b=lej9uEDEjZabn/z5niJwbM9CohBtKWItWnYN+ztWrG2xjSGMjmY4S8DnCTjeDfGm0Gsi
	 LLzxxKbPsBX0AtZznacT1arL+u/3q31rFKarNzyaMn2T1u9VgcupdplsCdb1wiErR7ZNi
	 uZC+VXuqW/tVWs9uFEjVgUzgM0yL99ZNFkZoxGaUG5HHLwc2X0B0Vt5XLYAOpfGGqA83K
	 mdUkwC8G9CDUsstxW7RCHqRzXKNxj3jaYeWX/lEgM9W3MBvVQZWhZFG1JK9s7G5X4qZp4
	 ixxS7heW49MFfdWgjBWBFknc+b4OfyDC7d2H1O3chaEa6zqATOgdlMtPFsLMJ90xEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpZPVEjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95503606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpZPVEjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2927F1F01564;
	Mon, 14 Dec 2026 18:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273939;
	bh=/J6AtDM13euZLbLOv2N3NtsZIY4ZQQBiOhj4qDX0xKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpZPVEjcgmxTu3s1L7RHWcvy/mosFFv+VbwIRowrc2NgfdmnRAiEKKMlEw/30JZYr
	 QaKj4XcWg/sUALOzktQSPZZbeX14HAjKm5xdpxfmwMwt6zOUZDJg3eUDD4Q6+yfE9Y
	 Rf1AnqMkLeEwrK2kYoQ6fOyi5mlk8uqzWg+b7emScjjzD7CMl6AnESd44NXca1hEUt
	 qli4ZNO2T1Kz8hVAujAKoy7GmWxARwfADYud1Fn4I2fBcMK9uRtY+OoDX//ZgLrqG1
	 Lb5n5dahWZm5cRBJdbNnsCtv03Yw4RRDsTIoab0g8vDBdgkrXps0xIOCHBwX7HyfcG
	 v08ielw2UKIjg==
Message-ID: <sashiko-outbox-269288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf pmu-events: Replace backup filename filters
 with git warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214183601.638975-1-irogers@google.com>
References: <20261214183601.638975-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:45:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] perf pmu-events: missing Signed-off-by trailer in commit
  message
- [Low] perf pmu-events: arch=3Dnone skips untracked warning before build
  fails
--

commit 00f15bb87ffbd0af80d6681e229990d767b55760
Author: Ian Rogers <irogers@google.com>

> perf pmu-events: Replace backup filename filters with git warning
>
> Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
> files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
> with in-memory tree map and ignore backups"), and commit 112d990b7c28
> ("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
> hardcoded filename heuristics to skip multi-dot backup copies and git
> mergetool backup files ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").
>
> As James Clark pointed out during review, hardcoded backup-filename
> patterns are fragile and incomplete compared to letting git report
> untracked files in a dirty worktree. Simplify the filtering and replace
> those heuristics with a git worktree warning:
> - Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
>   metric.IsValidJsonFilename(), keeping only the minimal structural and
>   bisect guards (hidden dotfiles, os.path.isfile(), isinstance(data,
>   list), metricgroups.json, GENERATED_JSON_NAMES for leftover in-tree
>   generated files, and IsValidDirName()'s dot check so directory names
>   stay valid C identifiers in file_name_to_table_name()).
> - Drop the matching backup-filename -not -name clauses from
>   FIND_SRC_EXPR in tools/perf/pmu-events/Build.
> - Add _warn_untracked_files() in tools/perf/pmu-events/jevents.py to
>   query tracked files from the git index via "git ls-files -z -- <archs>"
>   when starting_dir is inside a git worktree (skipped for arch=3D"none"
>   to avoid duplicate warnings, and silently doing nothing outside git
>   or when no files are tracked), and diff the exact set of source JSON
>   files collected by scan_arch_tree() (plus existing mapfile.csv files)
>   against that index set. Diffing against tracked paths avoids a second
>   working-tree walk, catches gitignored files and untracked directory
>   symlinks that scan_arch_tree() still compiles in, and matches
>   os.scandir()'s os.fsdecode() encoding.
>
> For example, if an untracked backup file is left in the tree, jevents.py
> emits on stderr (truncating with "(and N more)" past five files):
>
>   Warning: untracked files in pmu-events/arch included in pmu-events.c:
>     x86/skylake/cache.bak.json
>     Remove stray/backup files or 'git add' new ones.
>
> Suggested-by: James Clark <james.clark@linaro.org>
> Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e=
903770b198@linaro.org/

[Severity: High]
This commit is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jev=
ents.py
> index cd32867797994..83b6b6cef4aa7 100755
> --- a/tools/perf/pmu-events/jevents.py
> +++ b/tools/perf/pmu-events/jevents.py

[ ... ]

> @@ -2308,6 +2342,20 @@ struct pmu_table_entry {
>    for arch in archs:
>      scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', (), skip_src_ge=
nerated)
> =20
> +  if _args.arch !=3D 'none':
> +    included_src_files: Set[str] =3D set()
> +    for arch in archs:
> +      for filename in arch_std_files[arch]:
> +        included_src_files.add(f'{arch}/{filename}')
> +      for parents, files in arch_model_files[arch].items():
> +        prefix =3D '/'.join((arch,) + parents)
> +        for filename in files:
> +          included_src_files.add(f'{prefix}/{filename}')
> +      if (arch not in ('common', 'test') and
> +          os.path.isfile(f'{_args.starting_dir}/{arch}/mapfile.csv')):
> +        included_src_files.add(f'{arch}/mapfile.csv')
> +    _warn_untracked_files(_args.starting_dir, archs, included_src_files)

[Severity: Low]
Does skipping _warn_untracked_files() when _args.arch =3D=3D 'none' hide the
warning whenever an untracked JSON file is left under common/ or test/?

In tools/perf/pmu-events/Build, the empty-pmu-events.c test runs jevents.py
with arch=3Dnone before pmu-events.c (waiting only on legacy-cache.json whi=
le
pmu-events.c waits on the metric generators).  A stray file under common/ or
test/ fails that test before the regular pass runs, so no warning appears.

Direct jevents.py none none runs to regenerate empty-pmu-events.c also
silently include untracked files without warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214183601.6389=
75-1-irogers@google.com?part=3D1
