Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607760;
	b=PkayK51Rzz8GuWz7TPiwCZDU1ZYGAqrWOXLQgVYspgCandQX5u2Tf39wl7qQAOGV2eZT
	 rwz5P8SVwKQAfkCTBvGa52KnJUlHmEEI6kvj0DMU71huGrAS1BiqwUGoxbkfjKndOQrOD
	 4biGAW6XWhb8H3UFu9yXk4WKQmIr6W0+Vs0OOMBntB+tEmeatk07idfyWQLB8bLdugznr
	 2Fh9k6gbw+YQbE9o+Iji8mbHhZZ446cdJdkSAGB64geUhT44OduR1stYcwR38yT+4SCYt
	 NoxqQusDEgPkl+M/ODe6Y31BYSAq13h9vl+EmbwwjnGaKW9uS+P7CCW/oOVHxCtX3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZDcRPC7Xm3SKmYzyZOZVgznRz9EBd6L2K5XjuzO4xRc=;
	b=Co6ChSdAsBJhZiWdkBthlLL/BBMPoXxcp2M5J8Tt4GNorMCwjg9rslwFt/Ng8CvQYKcr
	 Wh91rJv9Cgdw59U/EerYDOe/Is1fFFjQo81HoFKpZbiML33FO2/E3rMLal+bgsPei8AiI
	 G+qt+MlyIQzo2bqK5Sbb5kMQ2N/D/5RhboTh0+WEL+NTb6SM3oxC8SNjP1mBd/YK0hrR5
	 3YMGp4MiUVwDNgG76uvqonwjiWEvTz70+SFgTtL4B/rIhDXHKFQF0GleX8+Fv0DcAf/pB
	 uH/4+QZpc2dbyMZ1S+Ek8wfgrXSUhhyYCyXTPvzuF+9KPkyPtozuWt8Zk53SBS9loNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZdZSxFC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15613606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 05:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdZSxFC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4710A1F000D9;
	Wed, 30 Dec 2026 05:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798607759;
	bh=ZDcRPC7Xm3SKmYzyZOZVgznRz9EBd6L2K5XjuzO4xRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdZSxFC/c2hqEbhdGytPmOoHXER1KJoNgviTJAMdyrzAJvrFRZO6cReD4PB7TE4qj
	 5GEPyi2jzsdYKO6EFzmBuuxCYxrpjH/rYk9FRaWTBekpUMvwdKZeTZrWc6HuSwtW/T
	 bw0nnqTlF9QCy13dcdcJIWqhB+BVg5zeGvsy7TEg0du26Z2sUSIMFpAJrM3mmeersU
	 8gKn6dmm5g/abvLWeIz9MCxx+YoP3c3lvEQK3EKOHgvB9uMk2/Dpzk6Rvvz55Pzkbz
	 ICbK/C3w7nOnVIAHuYDmhCg647spqC7nRn4XmHeIFbOv73476ypbdXu32yuhZ6WPHR
	 gUiO9qIYqIWoA==
Message-ID: <sashiko-outbox-292308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] perf trace-event: use-after-free on cached
 evsel->tp_format when trace_report() runs twice on one perf.data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230130553.215110049-1-junzheyu1@gmail.com>
References: <20261230130553.215110049-1-junzheyu1@gmail.com>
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
Date: Wed, 30 Dec 2026 05:15:58 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] perf: missing Signed-off-by trailer in commit message
- [Medium] perf trace-event: trace_report() error path still frees
  reused tep_handle
- [Medium] perf trace-event: reused tep_handle mutated and duplicated by
  trace_report()
- [Low] perf: Fixes trailer is line-wrapped across two lines
- [Low] perf: commit message misattributes teardown to
  trace_event__exit()
- [Low] perf trace-event: dead trace_event__cleanup() call in
  trace_event__init()
--

commit 1ab0e6b48fbdaf197ae100b06e8f06da8c239a2a
Author: Junzhe Yu <junzheyu1@gmail.com>

> perf trace-event: use-after-free on cached evsel->tp_format when trace_re=
port() runs twice on one perf.data
>
> Hello,
>
> perf script can hit a heap use-after-free while decoding samples of a
> perf.data file that carries its tracing data twice: once as the
> HEADER_TRACING_DATA feature section and once as an inline
> PERF_RECORD_HEADER_TRACING_DATA record (the file reader dispatches type
> 66 in file mode too).
>
> Since 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
> trace_event__cleanup()/trace_event__init()"), trace_event__init()
> unconditionally calls trace_event__cleanup() first, which tep_free()s a
> handle that may still be referenced: after the feature section is
> parsed, perf_session__read_header() caches each tracepoint evsel's
> tp_format as a struct tep_event * owned by that handle
> (evlist__prepare_tracepoint_events). The inline record re-enters
> trace_report(), trace_event__init() frees the old handle, and the
> second evlist__prepare_tracepoint_events() call returns early per evsel
> ("already prepared"), so the dangling pointers survive. Decoding the
> next sample then reads the freed tep_event in
> event_format__fprintf() -> tep_print_event(event->tep, ...).
>
> Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> A small program writes a 4200-byte perf.data: one
> PERF_TYPE_TRACEPOINT evsel (config 49), a HEADER_TRACING_DATA feature
> section with a hand-written ftrace blob declaring sched:sched_switch
> with ID 49, a PERF_RECORD_HEADER_TRACING_DATA record carrying the same
> blob, and one PERF_RECORD_SAMPLE with raw data. perf script -i on an
> ASan build of tools/perf from c44104f3642d (v7.4-rc3-803) reports:
>
>   ERROR: AddressSanitizer: heap-use-after-free ... READ of size 8
>     #0 event_format__fprintf util/trace-event-parse.c:49
>     #1 process_event builtin-script.c:2695
>     #2 process_sample_event builtin-script.c:2912
>   freed by:
>     tep_free <- trace_event__cleanup util/trace-event.c:71
>             <- trace_event__init util/trace-event.c:28
>             <- trace_report util/trace-event-read.c:441
>             <- perf_event__process_tracing_data util/header.c:5999
>   previously allocated by:
>     tep_parse_event <- read_event_file <- trace_report
>                     <- process_tracing_data util/header.c:3049
>                     <- perf_session__read_header util/header.c:5499
>
> Two related details that shaped the reproducer, in case they deserve
> attention on their own: trace_data_size (trace-event-read.c) is a
> static accumulator that trace_report() never resets, so a second call
> in the same process reports double the bytes and fails the size check
> in perf_event__process_tracing_data(); and the file-mode reader adds
> the handler's return value to header.size when advancing, which
> double-counts a tracing-data record's payload in a file.
>
> trace_event__init() can simply reuse a live handle instead of tearing
> it down; the pre-6c07d49ef3be code did that implicitly (and leaked).
>
> With this guard the same file parses cleanly and the sample prints
> normally; the handle is still released exactly once by
> trace_event__exit() at the end of the command (that function comes from
> "perf trace-event: Free the global trace_event when a command ends",
> 5a3d7afdfb6c, which does not guard trace_event__init() against a live
> handle and so does not cover this case). On master ec4bfec84a86
> (2026-12-29) tools/perf/util/trace-event.c is identical to the tested
> commit; perf script there reads the cached format through the
> evsel__tp_format() accessor instead of the evsel->tp_format field, with
> the same lifetime.

[Severity: Low]
Does trace_event__exit() actually release the handle populated by
trace_report()?  trace_event__exit() only cleans up the file-scope static
tevent, whereas trace_report() initializes session->tevent, which is freed
by perf_session__delete() via trace_event__cleanup(&session->tevent).

> I can send the reproducer (a generator for the perf.data and the ASan
> log) if you want it.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com
>
> Fixes: 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
>  trace_event__cleanup()/trace_event__init()")

[Severity: High]
This patch is missing a Signed-off-by: trailer, which is required for
submission under Documentation/process/submitting-patches.rst.

[Severity: Low]
The Fixes: trailer is wrapped across two lines and should be on a single
unwrapped line:

  Fixes: 6c07d49ef3be ("perf trace-event: Avoid double free and leak in tra=
ce_event__cleanup()/trace_event__init()")

> diff --git a/tools/perf/util/trace-event.c b/tools/perf/util/trace-event.c
> index 819542a73f555..44779c06913ce 100644
> --- a/tools/perf/util/trace-event.c
> +++ b/tools/perf/util/trace-event.c
> @@ -25,6 +25,19 @@ int trace_event__init(struct trace_event *t)
>  {
>  	struct tep_handle *pevent;
> =20
> +	/*
> +	 * A handle may already be live here: a perf.data file can carry a
> +	 * HEADER_TRACING_DATA feature section and an inline
> +	 * PERF_RECORD_HEADER_TRACING_DATA record (or two such records), so
> +	 * trace_report() can be entered more than once in a single run.
> +	 * tep_event pointers from the existing handle are cached in
> +	 * evsel->tp_format; tearing the handle down would turn them into
> +	 * dangling pointers used later during sample decoding.  Reuse the
> +	 * handle instead of freeing it and allocating a new one.
> +	 */
> +	if (t->pevent)
> +		return 0;

[Severity: Medium]
Can trace_report() still free the live tep_handle on a parse error and
leave cached evsel->tp_format pointers dangling?

Because trace_event__init() returns 0 without telling trace_report() that
the handle was already live, trace_report() still arms its local cleanup
pointer:

tools/perf/util/trace-event-read.c:trace_report() {
    ...
	if (trace_event__init(tevent)) {
		pr_debug("trace_event__init failed");
		goto out;
	}

	pevent =3D tevent->pevent;
    ...
out:
	if (pevent)
		trace_event__cleanup(tevent);
    ...
}

If a second, malformed PERF_RECORD_HEADER_TRACING_DATA record fails to
parse, trace_report() calls trace_event__cleanup(tevent) and returns -1.
perf_event__process_tracing_data() does not check for size_read < 0, so
when tracing_data.size is 0, PERF_ALIGN(-1, sizeof(u64)) - (-1) yields
padding 1 and size_read + padding =3D=3D 0, allowing processing to continue
and hit the same heap use-after-free on the next sample.

trace_report() should avoid tearing down a pre-existing handle on error,
and perf_event__process_tracing_data() should reject size_read < 0.

[Severity: Medium]
Can reusing the live tep_handle let a second trace_report() corrupt
already-cached events and accumulate duplicate state?

After trace_event__init() returns the existing handle, trace_report()
still calls tep_set_file_bigendian(), tep_set_long_size(),
tep_set_page_size(), and read_header_files() on it.  If a later
tracing-data payload has different metadata, this corrupts decoding of
previously cached evsel->tp_format events.

It also re-runs read_ftrace_files(), read_event_files(),
read_ftrace_printk(), and read_saved_cmdline(), appending duplicate
entries that libtraceevent cannot free until the handle is destroyed.

Skipping or rejecting duplicate tracing-data payloads instead of
reparsing into a live handle would avoid both issues.

> +
>  	trace_event__cleanup(t);

[Severity: Low]
Can this trace_event__cleanup(t) call be removed now?  With the early
return above, t->pevent is guaranteed to be NULL here, and
trace_event__cleanup() returns immediately when !t->pevent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230130553.2151=
10049-1-junzheyu1@gmail.com?part=3D1
