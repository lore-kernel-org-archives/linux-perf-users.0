Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850237;
	b=HBU7fQocg1eOYm7gF8T1mPrMb8IOU6Cw3s0gBdAjdGF7gNVnhRcqUzRJJfRDYnrJn8Ad
	 9d0aOLpW7ewDDzNAHpYidTOpuwllgSN+9DeXDFSVFWIblepmYBpfQdsXGxcq/8+emen2y
	 uQA+GQD3KorldVZcDjmEi5H+fQD+wt3+MjfNp5+9qMMn9tJPBMZmyS852Ywr9A3P36eEt
	 2JN0n0cqHvvopuXebKnR2QlqpfmJ5sd+tvbKVZZW49gLfD2IWKcvokbNxB4jRS4yPAKZ3
	 VRJdil/lPp0Vs+wk4qIvT1gtlXeY2ajhec+73NlrhRTyiXI0XjHH6a756X+5xVbnZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zTHX4uzTsKchgceI+vASECa1NuKAqVg2aRxFWZn6bIw=;
	b=sVx+mqKs2Whff0wRpRsLV/A0s73hzQtsaMDoFDfDBjlZ/qNUbM+8zZ9MmimbieVQbCbc
	 hUsAhkYnt5Sb3wvQdxPh//yAIPRKi/9jPeUbFDPksJudMyW8rLgfjtHttRpC6MSi3p8Bn
	 yF2p0fGHMlLkfOdzZ9jgoGQoVy7N0m9a/qGvd5z4bAMnGVqRQFQ/X6QSxZ7ccNwZf5Z/9
	 FAvq8BmC11y7XosvepRLBWkAi6Z+k9cRr8Zl/QST0vISsyX677VKV/pOT5oWS48b8uAEN
	 AlBrgOehR2mWbPkA609AlyIhoxo9XLiUDNjq09y8K259R0nYpYSds7XvPtnutCGiX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X04H6cPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E51A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 21:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X04H6cPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4291F0092B;
	Wed,  9 Dec 2026 21:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850237;
	bh=zTHX4uzTsKchgceI+vASECa1NuKAqVg2aRxFWZn6bIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X04H6cPLDkT2nhF6OuJWBE7GDPwkDWtePFQ0p727ATjwVzyldG4uSGakcxp0uwhao
	 OYCbAVUQnQd0jVy7OqeXBbJfUdHbCg6OABHG7knoO9Cq79aBVp3kxLXFGlLNCk19vl
	 j0BOZpfDTP+YYHgoZ6S5/EZjJWe2fxeXovxnN6NdNUGDgE5EXEy1mkJIht3cC/tTvk
	 6OTLajRLu2tK6Es/JX/ZInjVpTyhuxHuAvQWb3zA+EuG3InzaFBkHsY/YGvhcHF0YU
	 hXdLDm4ag7CShDuF45jyd8/jGfK4GJ61sRrFpkCQgl3uv+/etO9bYyFjXmTi4T2m3e
	 6qbLoU/+a239A==
Message-ID: <sashiko-outbox-259685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/5] perf annotate-data: Print the data type cache
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209204948.22110-6-acme@kernel.org>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-6-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 21:03:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf annotate: UAF of comm from thread__comm_str() in
  dtype_cache__debug()
- [Low] perf annotate: unconditional dtype_cache__delete() slows NDEBUG
  exit
--

commit f104567be0ed95c68e5d831c8b9337922e7fd4dc
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Print the data type cache lookups

This commit adds a --debug dtype-cache option to print data type cache
utilization summaries at session end and per-lookup trace lines at level 2.
It also calls dtype_cache__delete() directly in cmd_annotate() so the
summary is printed even when perf_session__delete() is skipped.

> diff --git a/tools/perf/builtin-annotate.c b/tools/perf/builtin-annotate.c
> index bbac3d3910826..a0469ea85a93f 100644
> --- a/tools/perf/builtin-annotate.c
> +++ b/tools/perf/builtin-annotate.c
> @@ -992,6 +992,12 @@ int cmd_annotate(int argc, const char **argv)
>  	ret =3D __cmd_annotate(&annotate);
> =20
>  out_delete:
> +	/*
> +	 * --debug dtype-cache summarizes here: the teardown below is skipped
> +	 * in non-debug builds, and the summary is the point of the option.
> +	 * A second call from perf_session__delete() finds no lookup to report.
> +	 */
> +	dtype_cache__delete();
>  	/*
>  	 * Speed up the exit process by only deleting for debug builds. For
>  	 * large files this can save time.

[Severity: Low]
Does calling dtype_cache__delete() unconditionally here slow down exit in
release builds?

Even when --debug dtype-cache is not enabled, dtype_cache__delete() walks
the entire dtype_cache hashmap, performing an atomic dso__put() and two
heap frees per entry.  In default NDEBUG builds this undermines the
fast-exit optimization right below it.

Guarding the call on debug_dtype_cache > 0, or only flushing the summary
on the NDEBUG exit path, would avoid the teardown overhead.

[ ... ]

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 423587a4cd995..38258a81d5651 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> +static void dtype_cache__debug(struct hist_entry *he, struct evsel *evse=
l,
> +			       const char *where, struct dso *dso, u64 ip,
> +			       struct dtype_cache *dc)
> +{
> +	const char *comm =3D he->thread ? thread__comm_str(he->thread) : NULL;
> +	const char *name =3D dso ? dso__name(dso) : NULL;
> +	const char *event =3D evsel ? evsel__name(evsel) : NULL;
> +
> +	if (!comm)
> +		comm =3D "?";
> +	if (!name)
> +		name =3D "[unknown]";
> +	if (!event)
> +		event =3D "?";
> +
> +	if (!dc) {
> +		dtype_cache__printf("dtype-cache: %s MISS event=3D%s cpu=3D%d comm=3D%=
s "
> +				    "key=3D%s:%#" PRIx64 " sample=3D%#" PRIx64 "\n",
> +				    where, event, he->cpu, comm, name, ip, he->ip);
> +		return;
> +	}

[Severity: Medium]
Can comm become a dangling pointer before dtype_cache__printf() reads it?

thread__comm_str() releases thread__comm_lock before returning a raw
pointer into struct comm_str without taking a reference.  In perf top with
--debug dtype-cache=3D2 and code-with-type annotation enabled,
display_thread_tui and process_thread run concurrently:

display_thread_tui                 process_thread
annotate_browser__write()
  ...
  dtype_cache__debug()
    comm =3D thread__comm_str(...)
      down_read(comm_lock)
      up_read(comm_lock)
                                   machine__process_comm_event()
                                     __thread__set_comm()
                                       down_write(comm_lock)
                                       ____thread__set_comm()
                                         comm__override()
                                           comm_str__put(old)
                                             RC_CHK_FREE(old)
    dtype_cache__printf(..., comm)  <-- use-after-free

When a thread still carries its initial default :tid comm string,
comm__override() drops the last references to the old comm_str and frees
it via comm_strs__remove_if_last().  vfprintf() then reads freed heap
memory, which can crash perf top or corrupt the debug output.

Copying the comm string while holding down_read(thread__comm_lock(...)),
or formatting the line under that lock, would prevent the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209204948.2211=
0-1-acme@kernel.org?part=3D5
