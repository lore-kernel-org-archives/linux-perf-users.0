Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347936;
	b=YeBN7ZRBHMVlTeM2QHw/HFaDFHHu+VJHOFjql3+6/OBhCVhzbrYS+EiRgxtnxzFNW5fp
	 nMlYBUJhAWJYiWqf7tGix41k/p0SCdmSFE/G/I0pIjKiRDclAl02UyArCsbMp+qngMSzw
	 MJgHg0RrWpCpSdP7ixRcaWKwZelZqLayPQKen/oXjo7UoTMj0IPBAEAw9rDIg/abXaNim
	 06lHmblpsLB73kVVvUavR1EvXj5FSW9GaSm/MlBlMenj6YUIm4xftG7g9cHDW2cmzA7J1
	 SSZJK/YsqT6CME/N8aIqt6Oe5PAQG/mhEO0ux4A0wVyLwBn7ktrTqGJyFTrT9/kBEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VvpcoMljsQ8NFHxmwa1Nkw+L7QewPymXoenB1Rg/Xko=;
	b=KMoCR+uYwRYhvpPEuRRNC2AuN2ZTAK5bikAt8K7gSBTICIrrwqP9sno5kZpvAXYb8mAg
	 osMBuHXZpT3sJm1nc1GyrB9JMSvO3gnF0YkhZ5YI82ZIXunzdGY6CM0Am/tIJQEEZBoYG
	 1zj9Xbq5A6obM9KiYT9j+x/86y8MBxKBH8t+m4p7afXVPNmshza0QrlHi8KFq6MpzDrDX
	 VTqjhGR6qMZyV/CYFPf7yo6PsHOso21ld8V4oBexv3aa8dDZMJ3lMAWrQqSv9LiKqsbGM
	 J24Rbd6WBSmyguGZX8EHnxvF21x4gd4McQN1DEMru5aclHWTs5TPNPXiB4oAkt62BVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtSQ6gYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88756606A6A1
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtSQ6gYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4451F00A0B;
	Fri,  4 Dec 2026 01:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347936;
	bh=VvpcoMljsQ8NFHxmwa1Nkw+L7QewPymXoenB1Rg/Xko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jtSQ6gYFH1BUwtK04aFmk5aHsqbXok9dT2PeCjy5tAk2kpeNA4uGAYZvzeBVsxpQ9
	 zQPKXP5/GYiXKJ4rAlolLljfBBesGh47YNG0Q5auOJRgjUi4jJLd2ua7lSOHOvMuL3
	 3h05WI3pws9fLHWbt5YVysDQdtbCL7F66vFRDHod/IsDQGlF1qnAbhhbJg4pWYCcUU
	 o/+ThN8a0vYu3807X9z6LgGbaHH9IObR+iIfg1ERFJ68c0z0hJK/lALF5ftnA4Gj/v
	 E7Mc7CdiWxzbHUqhpBPtCj5n/aoeWrjVVcYmTcWH5PF5Hj1U0hNGuLyp/aOOy4L8Io
	 YlNUFU6WKXLbQ==
Message-ID: <sashiko-outbox-248896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/11] perf pmu: Generalize pmu_alias_info_file() and
 lazy single-event sysfs loading
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204011029.1946921-2-irogers@google.com>
References: <20261204011029.1946921-1-irogers@google.com>
 <20261204011029.1946921-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:32:15 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: perf_pmu__find_alias() drops fncache negative caching
  on sysfs misses
- [Low] perf pmu: missing limits.h include and unused stdint.h in pmu.c
- [Low] perf pmu: perf_pmu__find_alias() rejects NAME_MAX-byte filenames
--

commit c18e0db8cd70b14b1f0446e07236f035cf280476
Author: Ian Rogers <irogers@google.com>

perf pmu: Generalize pmu_alias_info_file() and lazy single-event sysfs load=
ing

This commit adds extended event sidecar classification to
pmu_alias_info_file(), switches sysfs sidecar readers to openat() relative
to an open events/ directory fd, and changes perf_pmu__find_alias() to
lazily open only the requested event and its sidecars.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index 1ae8bcf71c68f..c5ab6c6881990 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -10,9 +10,11 @@
>  #include <unistd.h>
>  #include <errno.h>
>  #include <stdbool.h>
> +#include <stdint.h>
>  #include <stdio.h>
>  #include <stdlib.h>
>  #include <string.h>
> +#include <strings.h>
>  #include <dirent.h>
>  #include <api/fs/fs.h>
>  #include <api/io.h>

[Severity: Low]
Is <stdint.h> needed here?  No stdint.h types or macros are used in
tools/perf/util/pmu.c, while this commit adds new uses of NAME_MAX and
PATH_MAX without explicitly including <limits.h>, which can break builds
on libc implementations such as musl if transitive includes change.

[ ... ]

>  static struct perf_pmu_alias *perf_pmu__find_alias(struct perf_pmu *pmu,
>  						   const char *name,
>  						   bool load)
>  {
> -	struct perf_pmu_alias *alias;
> -	bool has_sysfs_event;
> -	char event_file_name[NAME_MAX + 8];
> +	struct perf_pmu_alias *alias =3D NULL;
> +	char path[PATH_MAX];
> +	char lower_name[NAME_MAX];
> +	char upper_name[NAME_MAX];
> +	const char *candidates[3];
> +	size_t nr_candidates =3D 0, name_len, path_len;
> +	int events_dir_fd;
> =20
>  	if (hashmap__find(pmu->aliases, name, &alias))
>  		return alias;
> @@ -452,29 +569,61 @@ static struct perf_pmu_alias *perf_pmu__find_alias(=
struct perf_pmu *pmu,
>  	if (!load || pmu->sysfs_aliases_loaded)
>  		return NULL;
> =20
> -	/*
> -	 * Test if alias/event 'name' exists in the PMU's sysfs/events
> -	 * directory. If not skip parsing the sysfs aliases. Sysfs event
> -	 * name must be all lower or all upper case.
> -	 */
> -	scnprintf(event_file_name, sizeof(event_file_name), "events/%s", name);
> -	for (size_t i =3D 7, n =3D 7 + strlen(name); i < n; i++)
> -		event_file_name[i] =3D tolower(event_file_name[i]);
> +	name_len =3D strlen(name);
> +	if (name_len =3D=3D 0 || name_len >=3D NAME_MAX || name[0] =3D=3D '.' ||
> +	    strchr(name, '/') || pmu_alias_info_file(name))
> +		return NULL;

[Severity: Low]
Does perf_pmu__find_alias() silently reject valid NAME_MAX-byte event
filenames?

NAME_MAX (255) excludes the null terminator, whereas __pmu_aliases_parse()
enumerates up to NAME_MAX bytes via io_dirent64's d_name[NAME_MAX + 1].
Sizing lower_name and upper_name to NAME_MAX + 1 and checking
name_len > NAME_MAX would keep lazy lookup consistent with full scans.

Later in this series, commit "perf pmu: Switch alias resolution and
enumeration to layered PMU stack" carries the same NAME_MAX sizing and
len >=3D NAME_MAX check into sysfs_layer_find_event() and
user_dir_find_event_pmu_cb().

> -	has_sysfs_event =3D perf_pmu__file_exists(pmu, event_file_name);
> -	if (!has_sysfs_event) {
> -		for (size_t i =3D 7, n =3D 7 + strlen(name); i < n; i++)
> -			event_file_name[i] =3D toupper(event_file_name[i]);
> +	path_len =3D perf_pmu__event_source_devices_scnprintf(path, sizeof(path=
));
> +	if (!path_len)
> +		return NULL;
> +	scnprintf(path + path_len, sizeof(path) - path_len, "%s/events", pmu->n=
ame);
> =20
> -		has_sysfs_event =3D perf_pmu__file_exists(pmu, event_file_name);
> +	events_dir_fd =3D open(path, O_DIRECTORY | O_RDONLY);
> +	if (events_dir_fd =3D=3D -1) {
> +		if (errno =3D=3D ENOENT)
> +			pmu->sysfs_aliases_loaded =3D true;
> +		return NULL;
>  	}
> -	if (has_sysfs_event) {
> -		pmu_aliases_parse(pmu);
> -		if (hashmap__find(pmu->aliases, name, &alias))
> -			return alias;
> +
> +	candidates[nr_candidates++] =3D name;
> +	for (size_t i =3D 0; i < name_len; i++) {
> +		lower_name[i] =3D tolower((unsigned char)name[i]);
> +		upper_name[i] =3D toupper((unsigned char)name[i]);
>  	}
> +	lower_name[name_len] =3D '\0';
> +	upper_name[name_len] =3D '\0';
> =20
> -	return NULL;
> +	if (strcmp(lower_name, name) !=3D 0)
> +		candidates[nr_candidates++] =3D lower_name;
> +	if (strcmp(upper_name, name) !=3D 0 && strcmp(upper_name, lower_name) !=
=3D 0)
> +		candidates[nr_candidates++] =3D upper_name;
> +
> +	/*
> +	 * Lazily open only the requested event and its sidecars via openat()
> +	 * rather than scanning every file in sysfs/events/.
> +	 */
> +	for (size_t i =3D 0; i < nr_candidates; i++) {
> +		struct stat st;
> +		int fd =3D openat(events_dir_fd, candidates[i], O_RDONLY);

[Severity: Medium]
Does bypassing perf_pmu__file_exists() here reintroduce redundant sysfs
open syscalls on repeated negative lookups?

Previously, perf_pmu__file_exists() used fncache via file_available()
(d96645821e94 ("perf pmu: Use file system cache to optimize sysfs
access")), avoiding syscalls on repeated misses, and the first sysfs hit
set sysfs_aliases_loaded.  Now every miss opens events/ and calls openat().

When parsing multiple metrics, parse_events_multi_pmu_add() scans every
sysfs PMU via perf_pmu__have_event() for each bare metric event, repeating
these uncached syscalls across all non-matching PMUs with an events/
directory.

Later in the series, commit "perf pmu: Switch alias resolution and
enumeration to layered PMU stack" removes the per-miss directory
open/close, but sysfs_layer_find_event() and pmu_layer__find_event() still
do not cache negative lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204011029.1946=
921-1-irogers@google.com?part=3D1
