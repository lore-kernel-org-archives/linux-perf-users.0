Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029000;
	b=P9qiKjfxoBakfp9s/CAU7llEEUQ5bkl2gJdUWE5hhq8SWmzcpehhgVpFf8Dx+iNDSoQd
	 e1zH0QoZvzqCLDur7f0REo3EsS9bCJFu4zsgU/kcNL261a6eTnXVTjW268Ratm5/1gspu
	 PofhHJq4fUCb9C8mQeGCihiNjYqcXLMon869V5RusI175U2cJfDB5LCOSj/9Epg1EKlyy
	 TP97oQ2KCtbV5AurxdT3DEayQxm/0g5SBrGv6jHGkqEqXGnYxKGk5y83qFtH0QhASj0zB
	 e2rtZyFRHQFxvrFRZVnpXJMkuBBRArk0OYs/WbKK9pCV7ktY4j+1pCPqqSYdKrUFSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVHWYYX82K5N+9OovWHRFmZhMKC3PCsGE1Sa4a4MGZk=;
	b=bGk8Od06rA2vg+54O0jSTudwJhSimE8DQdujH82Xr4rnJM9tJtRRp+O5m8FjoNKdutZM
	 69lLl0U7KiK2IHlJq550TvNXlR+04tqhK/u7sO/IVj9VzDXjU/+MnX8MlM7zpO8UROScH
	 6tbnnQj+FIewC5DndOmw6OlXZm5sf06tQ8Ey2XcUyboJDUZCWn6q6q+c+ia5aGW3VhVyH
	 pXLq8Aeg6rJtyqDqg5nUUTs6FFNr/aBddJ5Bam/4yKNfMz9P4zpJ73B/Gc+LNET0q2vmb
	 8m8WSqNj8mLNhYMi8x28gfPay+/4IH3AqSEy2bJjEHkdKXN+ZpyhdRDXly4NpajAGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSMMsn2L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3295606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 22:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSMMsn2L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400511F01562;
	Fri, 11 Dec 2026 22:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029000;
	bh=bVHWYYX82K5N+9OovWHRFmZhMKC3PCsGE1Sa4a4MGZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NSMMsn2LStStOStFgcsOAVlGmQvsyPkNFiMfv6D8AMImTm+t0HY4LrxadkEFFEI1A
	 PrHhPkhHgOIEA+M8quX4+SSZxS9F34+1YMGoupeViCW5OJw/xpMgsxOmiibBnOIvhF
	 QScdHOz4XGbh+FljWk9Oybu7dOP8WxWxQAJi8mtb0knTs7R32imNdEWzzjn5Dvgi5r
	 38UtxaY7R3H0ZuNGdVuaWGQku4vMNiFMktGAE/Kkbqenqhd/lDVzKNwR7QFOGh/A0C
	 xNqdsrkVUUOXMYuVjexkDBeIsPjRW+scFwyPTYna24q82T0leVe9NCA+sToHFjHI7E
	 R72U1+izmf8fg==
Message-ID: <sashiko-outbox-264694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf pmu-events: Replace backup filename filters
 with git warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211223254.4134887-1-irogers@google.com>
References: <20261211223254.4134887-1-irogers@google.com>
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
Date: Fri, 11 Dec 2026 22:43:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf pmu-events: _warn_untracked_files() hides gitignored files
- [Low] perf pmu-events: _warn_untracked_files() misses untracked dir
  symlinks
- [Low] perf pmu-events: encoding mismatch in _warn_untracked_files()
  skips warning
--

commit ad5b60b2848c3749532a54080b2987bd0ddbea48
Author: Ian Rogers <irogers@google.com>

perf pmu-events: Replace backup filename filters with git warning

This commit removes hardcoded backup filename filters from metric.py and
tools/perf/pmu-events/Build, and adds _warn_untracked_files() in jevents.py
to warn on stderr when untracked files in a git worktree are included in
pmu-events.c.

Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e90=
3770b198@linaro.org/

> diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jev=
ents.py
> index cd32867797994..4ae4f53e01eed 100755
> --- a/tools/perf/pmu-events/jevents.py
> +++ b/tools/perf/pmu-events/jevents.py

[ ... ]

> @@ -92,6 +93,42 @@ _valid_keys: Set[str] =3D {
>  }
> =20
> =20
> +def _warn_untracked_files(starting_dir: str, archs: Sequence[str],
> +                          included_files: Set[str]) -> None:
> +  """Warn on stderr if any included files under starting_dir are untrack=
ed in git."""
> +  if not archs or not included_files:
> +    return
> +  try:
> +    result =3D subprocess.run(
> +        ['git', '-C', os.path.abspath(starting_dir), 'ls-files',
> +         '--others', '--exclude-standard', '-z', '--', *archs],
> +        stdout=3Dsubprocess.PIPE,
> +        stderr=3Dsubprocess.DEVNULL,
> +        check=3DFalse,
> +    )

[Severity: Low]
Will --exclude-standard hide gitignored files that scan_arch_tree() still
compiles into pmu-events.c?

Because scan_arch_tree() ignores gitignore rules, untracked files matching
the root .gitignore (such as *.spdx.json or compile_commands.json) or a
user's global excludes file (where backup patterns like *.bak.json often
live) are compiled in without any warning.  Running git ls-files --others
also re-walks the working tree after scan_arch_tree() already walked it.

Querying tracked paths from the index with git ls-files -z -- *archs
(returning early if no paths are tracked) and diffing included_files
against that set avoids both the gitignore blind spot and the extra walk.

> +  except OSError:
> +    return
> +  if result.returncode !=3D 0 or not result.stdout:
> +    return
> +  untracked =3D []
> +  for raw in result.stdout.split(b'\0'):
> +    if not raw:
> +      continue
> +    rel =3D raw.decode('utf-8', errors=3D'replace')

[Severity: Low]
Can this decode mismatch the strings in included_files?

os.scandir() in scan_arch_tree() decodes filenames via os.fsdecode()
(surrogateescape), whereas decode('utf-8', errors=3D'replace') turns
non-UTF-8 bytes into replacement characters.  An untracked *metrics.json
with a non-UTF-8 name then misses the lookup and compiles in silently.

Checking os.fsdecode(raw) in included_files while keeping the replace
decoding for stderr output avoids the mismatch.

> +    if rel in included_files:
> +      untracked.append(rel)

[Severity: Low]
Does an exact path lookup miss JSON files reached through an untracked
directory symlink?

scan_arch_tree() uses item.is_dir(), which follows symlinks by default, so
JSON files under an untracked symlink like x86/skylake_bak -> skylake are
compiled into pmu-events.c.  git ls-files --others only reports the
symlink path itself, so it never matches the file paths in included_files.

Matching ancestor directory prefixes of included_files, or diffing
included_files against tracked paths from git ls-files -z -- *archs,
catches these as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223254.4134=
887-1-irogers@google.com?part=3D1
