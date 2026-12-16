Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452068;
	b=uqvexT+8fqni+dz6SkgN5HEVOFBjbl2LtBfcWyA1Mh7R6pX2HwN/lgBkU9VcqS2hmsaG
	 DxgRPu3b8CnyALaceodvGnAmVOE9X9awonk/8xt+dFwSsHUFfPewW7QNNQ0EdX6kgOMDt
	 4rVKddh0D2iil4OEAqP7vCOhUieb1D6430GnOP5u3g+o00gatkM++orkVnMPUL3amc7BD
	 tyUEpt3MsJ4Kj/kpkYjM8T80f4Hp6zvRLNdRAxK1n6UPNS//iO0CjzWJsp7AgCMQ+J8dI
	 zfJNHfdDXGubzqEjEJzapKHh0bmI12L2v3QyPE+Bq8xpjeca/MKgZhPKyKXRPiBY14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8oMS3iQkK44MqmhkfnQqaTuuScqEAnFge/uZeEcsjDY=;
	b=1n+KsPOGUEHFmBGk5lrWivqAk9+E0V2055eXRJVbPHMSeDmSpvmCyQKqiiwx44cmU68k
	 uzeBkJrPrNcIZwwdOWFeNvcfF12I3bGUZoxZB8sULGDT90jnWd0uDbeDBHEOlS7DuRUMC
	 Hr0aypZn9FKatCsxc26CCUlZllK3ODVcxITeHlOMzI93W8RByfjlcKsvhQ5wR9boGV5FB
	 T1ze5TcpA3MpF1DWc3oho/Y2cD2xSxM21EzET6fHB/d+qNyhXCnQlxLpZk75ZWzhqkNGq
	 itRFMBLimHzfBgDjPgsD68LB+/QSmUR3zgRcDQg8mRWOD12wAr5dxbxfixf6PodF5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lHY4K/Ql";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758F2606A699
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHY4K/Ql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049C81F00936;
	Wed, 16 Dec 2026 20:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452068;
	bh=8oMS3iQkK44MqmhkfnQqaTuuScqEAnFge/uZeEcsjDY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lHY4K/QlnAdENa2hG6izt4FpvqajoOLbNC7226uM4fSBFf1J9m888iv2xiWEYCbFq
	 eV1XUY4at1XRLYXjRuyPlVsr2gTDqUvRuqHeD1JltsdogSIDRkWS2NCkuwObxE02Bg
	 OMg2mGFyeDoRZyatne6mrd4Kcm+8he1q1OVGn3KAUYuBOUCZbV8v7VvWJlKc9Dma7s
	 ZHozgIqhvebWZli8ZX1dOnPFeH2tJONLEMHKVG6NX2mZYvAMTIo7K809XWaqArMrrt
	 aSGhDjP2GzhRHPWNmR+NgrEFPXHbyDMN6G75C3+URb7t+tvzQrL8jNThaiOtiW4cy3
	 kJW0q/5BM0bzQ==
Message-ID: <sashiko-outbox-273808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v28 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216195829.2632064-2-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
 <20261216195829.2632064-1-takano32@gmail.com>
 <20261216195829.2632064-2-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 20:14:27 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf: evlist enable/disable skip leaders with NULL core.fd
- [Medium] perf: evsel__open_cpu() misclassifies -EPERM as EIO in
  open_err
- [Medium] perf: evsel__open_cpu() inverts sign on non-errno tpebs open
  errors
- [Medium] perf: group_fd =3D=3D -2 sets err_thread, draining evlist threads
  in perf stat
--

commit 9e12fd67229e8a783fab957d24f57edd4e6e1e39
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit stops get_group_fd() from asserting when a group leader has
no perf_event_open() descriptor, records the leader's open error in
evsel->open_err to propagate it to group members, and makes
evsel__enable*() and evsel__disable*() treat non-tool events without a
descriptor array as no-ops.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..ded2254bb0410 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_=
map_idx)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
> +	else if (!evsel->core.fd)
> +		err =3D 0;
>  	else
>  		err =3D perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);

[Severity: Medium]
Can the member walk actually run through __evlist__enable() and
__evlist__disable() when the leader has no core.fd?

Both __evlist__enable() and __evlist__disable() in
tools/perf/util/evlist.c skip any entry with !pos->core.fd before calling
evsel__enable_cpu() or evsel__disable_cpu() (and again when updating
member->disabled), while also skipping non-leader members:

tools/perf/util/evlist.c:__evlist__enable() {
	...
	if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->c=
ore.fd)
		continue;
	...
	evsel__enable_cpu(pos, evlist_cpu_itr.cpu_map_idx);
}

For a group such as {retire_lat_event, duration_time} where the leader
never allocates core.fd, both the leader and the tool member are skipped,
so the member is never enabled or disabled.

[ ... ]

> @@ -3093,8 +3140,12 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  			group_fd =3D get_group_fd(evsel, idx, thread);
> =20
>  			if (group_fd =3D=3D -2) {
> +				int saved_errno =3D errno;
> +
>  				pr_debug("broken group leader for %s\n", evsel->name);
> -				err =3D -EINVAL;
> +				/* pr_debug() may clobber errno the caller needs */
> +				errno =3D saved_errno;
> +				err =3D -errno;
>  				goto out_close;
>  			}

[Severity: Medium]
Can jumping to out_close here drain evlist->threads in perf stat -a
--per-thread?

out_close sets threads->err_thread =3D thread (0) whenever err is non-zero.
If a leader fails before out_close (such as -ENOMEM in
__evsel__prepare_open()), the leader is skipped cleanly and the member
returns that non-EINVAL error with err_thread set to 0.

stat_handle_error() in tools/perf/builtin-stat.c then sees err_thread !=3D
-1, removes index 0 via thread_map__remove(), and retries.  Every retry
fails the same way, shifting the remaining entries in O(N^2) time until
evlist->threads is empty and evsel__open_cpu() returns 0 with no threads.

[ ... ]

> @@ -3183,8 +3234,16 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
>  	errno =3D old_errno;
>  out:
> -	if (err)
> +	if (err) {
>  		evsel->supported =3D false;
> +		/*
> +		 * evsel__tpebs_open() returns -1 on its internal errors;
> +		 * that is not an errno, so do not turn it into EPERM.
> +		 */
> +		evsel->open_err =3D err =3D=3D -1 ? EIO : -err;
> +	} else {
> +		evsel->open_err =3D 0;
> +	}
>  	return err;
>  }

[Severity: Medium]
Does this misclassify real -EPERM failures as EIO?

EPERM is 1 on Linux, so a genuine -EPERM from sys_perf_event_open() (for
example opening a tracepoint group leader like {sched:sched_switch,cycles}
without CAP_PERFMON) hits err =3D=3D -1 at the shared out: label and records
EIO in evsel->open_err.

Group members then get errno =3D EIO from get_group_fd(), overwriting
open_err in __run_perf_stat() so evsel__open_strerror() prints an I/O
error instead of the EPERM and perf_event_paranoid guidance.  Normalizing
tpebs errors on the evsel__is_retire_lat() branch would avoid this.

[Severity: Medium]
Can non-errno returns from evsel__tpebs_open() cause evsel__open_cpu() to
return a positive value on group members?

evsel__tpebs_open() can return a positive int directly from strcmp() in
tpebs_send_record_cmd(), which stores a negative value in evsel->open_err.
When a group member later hits group_fd =3D=3D -2, err =3D -errno negates t=
hat
back into a positive return (> 0).

Callers such as record__open() check evsel__open() < 0, so they treat the
failed member open as success even though its descriptors were closed.
Similarly, -ERR_RUN_COMMAND_* returns from start_command() store 10000+ in
evsel->open_err and propagate bogus errno values to group members.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216195829.2632=
064-1-takano32@gmail.com?part=3D1
