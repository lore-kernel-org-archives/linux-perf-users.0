Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410355;
	b=QMtkMn131iXmzG0qsQdvqMEjvYJOOiuYK/FAlOWbWmTVYKVAZPOLoQRK4hD0OY90g16y
	 1kKnr1Abyk3pmRWeRqxpp14nKkRmDLquc9/OcuFJAzo/1ygqpneYwqHgGAevwFXZW3XtH
	 rRR7A3Ub9N+gAT2UuIs+/Y01hdtAcUEAWcZmMbvatWCIL3EJu+2U8sd9lGews1q+XFhqk
	 byc7z9fE+J6rwsgIXoHowHFLdtYGI16/zEPcGOaWr/8yxjSuF8IgvkWN20UYWdcu34Ffu
	 TKOQMnEAEPSqVbZqoXbYwhyeFz3tJpE/t0vF0kcmAZFLFMEd9KglWFx+cgVxxxuneRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BBhJX7t22QAxsKWskTndpJStJNsAza64wkICB1j1wQc=;
	b=XzMH3DGVGnTsA4ZXB+e6hG5qmoNZj+DisjjuXoudMpSwwVKqLXDU3ttwf4ifFuty7Ji9
	 u0s4wVh+K6bp76dnfBawpbLG6C6yAJh2Z1Ct3URgfgT5aHI7tnEOIpNlT1W84iyWt5kxC
	 7E76ajnh0syarNG/nB/oJsY6pkAuDyBBxK8qoX2FP2QSxlpV8Quk/yB/Ke4ExPO1Q1gyP
	 VYv0+uDrMauIVfyOh3E0e8tSS7lfh0Hg7s9wlk+LN2yWv69vrK2Had4zwYM0PCI4chvwA
	 NfpQJZdQi6x6vKekNGb1443ABFAd2j0N0qaCUsqjJY6BKLXj1hR6uSDm/7kdDmz1EcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoSySJ9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB588606A321
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoSySJ9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D00F1F00936;
	Wed, 16 Dec 2026 08:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410355;
	bh=BBhJX7t22QAxsKWskTndpJStJNsAza64wkICB1j1wQc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WoSySJ9OUKK209tTpBdtU+OczFYhc+ZfB+WrrvVM8TBYBtMSDdO/ZcPOfCFy1aple
	 HD9RlMo/EWX6xBhiiiEf6sxypOgFZIJWc3ggCQwOgJWY3cXlgSaotwIpNGiahBp/bS
	 swBGnATysnZenD2TR6+z2TIaOpAPg5UnUbW48r6ij+u7D+/nUn9wjuS2tUDEAP+s0q
	 P8IJXf85dAfSlxOV78GsjFpoldjmt83o7+FMef7nYYfn+ikQdld95SkDZ3//b64nad
	 XlgENs/QqS2N2Bk5NgYzYtcrEMRDLbv1D+xSyH+GPJGAcwWHqQwnckgG3VanOtke8a
	 psNxP66a6t4cA==
Message-ID: <sashiko-outbox-272528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] perf tool_pmu: Add memory events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216081658.1172967-2-irogers@google.com>
References: <20261216081658.1172967-1-irogers@google.com>
 <20261216081658.1172967-2-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:39:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf tool_pmu: smaps_rollup events fail with ESRCH on kernel
  threads
- [Low] perf tool_pmu: unverified PID-reuse reopen in
  tool_pmu__transfer_memory_fd()
--

commit 1d10661a06ed55cda91dbdb914de0bc2425257bb
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add memory events

This commit adds 26 tool PMU events backed by /proc/<pid>/statm and
/proc/<pid>/smaps_rollup, supporting both per-process tracking with
thread-group deduplication and system-wide aggregation.

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index d2f7591747d94..a026d243fa06c 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -258,19 +607,436 @@ static int tool_pmu__read_stat(struct evsel *evsel=
, int cpu_map_idx, int thread,

[ ... ]

> +static int open_memory_pid_dir(enum tool_pmu_event ev, int pid,
> +			       struct perf_thread_map *threads, int thread,
> +			       int *seen_tgids, size_t seen_tgids_cap,
> +			       int *out_fd, int *out_tgid)
> +{

[ ... ]

> +	if (!redirected) {
> +		int probe =3D memory_dir_probe_mm(dir_fd, file);
> +
> +		if (probe < 0) {
> +			close(dir_fd);
> +			return probe;
> +		}
> +		if (probe =3D=3D 0) {
> +			/*
> +			 * Skip a NULL-mm thread (such as a zombie thread-group
> +			 * leader after pthread_exit()) without recording its
> +			 * tgid so a live sibling later in @threads opens it.
> +			 */
> +			if (seen_tgids && seen_tgids_cap && tgid > 0 &&
> +			    memory_dir_has_sibling_after(dir_fd, threads, thread)) {
> +				close(dir_fd);
> +				return 0;
> +			}
> +			if (!tool_pmu__is_statm_event(ev)) {
> +				int test_fd =3D openat(dir_fd, file, O_RDONLY | O_CLOEXEC);
> +
> +				if (test_fd < 0) {
> +					int err =3D -errno;
> +
> +					if (err =3D=3D -ENOENT &&
> +					    faccessat(dir_fd, "stat", F_OK, 0) < 0)
> +						err =3D -ESRCH;
> +					close(dir_fd);
> +					return err;
> +				}
> +				close(test_fd);
> +			}
> +		}
> +	}

[Severity: Medium]
Will this break smaps_rollup-backed memory events under
perf stat -a --per-thread?

Under -a --per-thread, evsel_list->core.threads includes every single-threa=
ded
kernel thread (task->mm =3D=3D NULL) and ignore_missing_thread is false.  H=
ere
probe is 0 and memory_dir_has_sibling_after() returns false, so openat() on
smaps_rollup always fails with -ESRCH from smaps_rollup_open().

evsel__tool_pmu_open() then unwinds and sets threads->err_thread, causing
stat_handle_error() to remove the kernel thread from the shared
evsel_list->core.threads without shifting core.fd or memory_stat.snapshots =
in
earlier already-opened evsels (such as cycles or memory_size).  That
permanently misaligns thread indices in earlier events, misattributing coun=
ts
to user processes and dropping trailing threads, and also triggers an O(K*N)
open-close-retry loop across all kernel threads.

[ ... ]

> +static void tool_pmu__transfer_memory_fd(struct evsel *evsel,
> +					 struct perf_thread_map *threads,
> +					 int fd_nr, int snap_nr,
> +					 int thread_idx, int old_fd)
> +{

[ ... ]

> +	for (int t =3D 0; t < limit; t++) {
> +		int t_tgid =3D -1, pid_t, new_fd =3D -1;
> +		int tmp_seen[2] =3D { 0, 0 };
> +		char buf[64];
> +
> +		if (t =3D=3D thread_idx || FD(evsel, 0, t) >=3D 0)
> +			continue;
> +		if (evsel->memory_stat.snapshots && t < snap_nr) {
> +			struct tool_pmu_memory_snapshot *t_snap =3D
> +				xyarray__entry(evsel->memory_stat.snapshots, 0, t);
> +
> +			t_tgid =3D t_snap->tgid;
> +		}
> +		if (t_tgid !=3D old_tgid)
> +			continue;
> +
> +		pid_t =3D perf_thread_map__pid(threads, t);
> +		if (pid_t <=3D 0)
> +			continue;
> +
> +		if (old_fd_live) {
> +			snprintf(buf, sizeof(buf), "task/%d", pid_t);
> +			if (faccessat(old_fd, buf, F_OK, 0) =3D=3D 0) {
> +				FD(evsel, 0, t) =3D old_fd;
> +				return;
> +			}
> +		}
> +		if (open_memory_pid_dir(ev, pid_t, threads, t, tmp_seen,
> +					ARRAY_SIZE(tmp_seen), &new_fd, NULL) =3D=3D 0 &&
> +		    new_fd >=3D 0) {
> +			FD(evsel, 0, t) =3D new_fd;
> +			break;
> +		}
> +	}

[Severity: Low]
Can this fallback open_memory_pid_dir() call bind FD(evsel, 0, t) to an
unrelated process if pid_t exited and its TID was recycled?

Because out_tgid is NULL, tool_pmu__transfer_memory_fd() never verifies that
the reopened /proc/<pid_t> still has tgid =3D=3D old_tgid, leaving snap->tg=
id set
to old_tgid while reading memory from the recycled process.  Passing &new_t=
gid
and checking new_tgid =3D=3D old_tgid before installing new_fd would avoid =
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081658.1172=
967-1-irogers@google.com?part=3D1
