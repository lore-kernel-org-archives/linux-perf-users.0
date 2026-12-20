Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797739177;
	b=5I2YflcX8rlPZga14BO1BX1m6WgL4ipVnCeIevfxpGYmUCt2uJo4GBqQ6mXfkFh4za0J
	 ws3A07hORRkSdu3Akn1ykexaZYgdCEQOAw6b7qpozO8j0SMWGmG0Sajk/XDLfprpU7W2y
	 EpmHyxjkM+QxbkWuKRPLa2KP7fxkRKa300JTyOP8uzn5tIVQYkDMtT05bP+ZcnZAJ0F6P
	 u/coqOBnPiXNqCQvSbz6+C5Ki/Zm29gLfCh1KynMd97FgpE8vQz/Z9qL3seg2IdxMZ95Z
	 D/sMaA99jCZaqSDOHB0RX+ETmiUEmWEG4r/4rdgagzyiLcxSvi99bJNso5rvMHOdvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797739177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h9r9eOirjNS0nTy3vSmc1YS5SckywgmC3muAE8euQ+Q=;
	b=nVL2PloDoa/+GKFCPk1okujpjCxoQw91KLSPiRIsRTjThds2S/r9SlCkkNmt/lFqdqXB
	 IlEQb0RILDU0dRhSJyfGoDjffCpdeKQSd0Ecirad0GmM0hlV4aZ5tU81RlnZJe9eoTVD1
	 BEcNm50yCfFO/xPm87/ZNpZQSljWiu0t1yCcD3N7BN9XCDrq623u5DyWGdsDhCnEuflcZ
	 EwWQ7xSQ5DshQCcps8OQm5DRVWLZ8M2c1elSRea0pCXqUvRkFgZL53dcxO+3RT3ka07wB
	 RzvhB53FnLUL6Os1tk45Q4xqdoSm4Oo9Y3w7qUGbHMEWoVQE2FZ52LhuSsnDMMDUJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC3olRC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2945606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 03:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC3olRC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADBA1F000D9;
	Sun, 20 Dec 2026 03:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797739176;
	bh=h9r9eOirjNS0nTy3vSmc1YS5SckywgmC3muAE8euQ+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nC3olRC4xZCga7ke3H55KfS+1ZSCLXFHWCGEFZDnO9tKpbZmwFIT4LYZi94DujqVZ
	 gMWlXx2uEJMQhvatd/NQzL6pRL5E79oXo2/YwBcn0/tBmO0f7Gzv8QO53gy2Rc9HRW
	 Wa2Boe62Lz8SQ0z+X+3J2Gl1ueIet92Nnu01Jm5uika0EwRIN0mUqDvWnzWKOH6Xk3
	 viDSMUx9V2PszUojO/7/Ahm69tolMhXeVBIv6npjjObb/McGtRVARpYAW56uvr5sRI
	 OD/VVqAYfMFRurhSBehWxmrl8l6QgiCDzebuY93+eziOwvOMMJuNt4utCprCo72eGE
	 d6cO4e3/YrsFA==
Message-ID: <sashiko-outbox-280097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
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
Date: Sun, 20 Dec 2026 03:59:36 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] perf data: missing c.tool.tracing_data breaks pipe-mode
  tracepoint conversion
- [Medium] perf data: bt_convert__perf2pprof() ignores positive
  pipe-mode error returns
- [Medium] perf data: bt_convert__perf2pprof() unlinks special files on
  error with -f
- [Low] perf data: pipe-mode callchain_param_setup() runs before
  HEADER_ARCH arrives
- [Low] perf data: bt_convert__perf2pprof() leaks symbol__init() state
  on exit
- [Low] perf data: unchecked size_t overflow before realloc() in
  data-convert-pprof
- [Low] perf data: unchecked u64-to-s64 cast and signed overflow on
  sample period
- [Low] perf data: uncached build_id__snprintf() and string interning
  per stack frame
- [Low] perf tools: per-sample heap allocation churn in
  serialize_profile()
- [Low] perf tools: empty output file leaked on gzdopen() failure in
  pprof_gz_open()
- [Low] perf data: omit tool.namespaces handler in
  bt_convert__perf2pprof()
--

commit 1161a9d285ffc110aecf290baad67f3f545b066d
Author: Alireza Haghdoost <haghdoost@uber.com>

perf data: Add --to-pprof conversion support

This commit adds --to-pprof conversion support to perf data convert,
exporting perf.data samples, callchains, mappings, and symbols into
gzipped google/pprof (profile.proto) format.

> diff --git a/tools/perf/util/data-convert-pprof.c b/tools/perf/util/data-=
convert-pprof.c
> new file mode 100644
> index 0000000000000..4e91e16dac2b0
> --- /dev/null
> +++ b/tools/perf/util/data-convert-pprof.c

[ ... ]

> +static int grow_array(struct convert_pprof *c, void **ptr, size_t *cap,
> +		      size_t need, size_t elem_size)
> +{
> +	size_t new_cap;
> +	void *new_ptr;
> +
> +	if (need <=3D *cap)
> +		return 0;
> +
> +	new_cap =3D *cap ? *cap * 2 : 64;
> +	while (new_cap < need)
> +		new_cap *=3D 2;
> +
> +	new_ptr =3D realloc(*ptr, new_cap * elem_size);
> +	if (!new_ptr)
> +		return c->err =3D -ENOMEM;

[ ... ]

> +	if (c->nr_strings + 1 > c->cap_strings) {
> +		size_t new_cap =3D c->cap_strings ? c->cap_strings * 2 : 64;
> +		char **new_strs =3D realloc(c->strings,
> +					  new_cap * sizeof(c->strings[0]));
> +		u64 *new_fids;
> +
> +		if (!new_strs) {
> +			c->err =3D -ENOMEM;
> +			return 0;
> +		}
> +		c->strings =3D new_strs;
> +		new_fids =3D realloc(c->str_func_id,
> +				   new_cap * sizeof(c->str_func_id[0]));

[Severity: Low]
Can new_cap * elem_size overflow size_t before calling realloc() in
grow_array() and pprof_intern_str()?

On 32-bit builds, wrapping to a smaller non-zero byte count for
non-power-of-two structs like struct pprof_mapping shrinks the allocation
while growing *cap, leading to an out-of-bounds heap write on the next
store.  Wrapping to zero causes glibc realloc() to free *ptr and return
NULL, leaving a dangling pointer that convert_pprof__exit() double frees.
Checking new_cap > SIZE_MAX / elem_size (or using reallocarray()) avoids
both.

[ ... ]

> +	if (dso) {
> +		const char *filename =3D dso__is_vdso(dso) ? dso__short_name(dso) :
> +							   dso__long_name(dso);
> +
> +		if ((!filename || !*filename) && dso__kernel(dso))
> +			filename =3D "[kernel.kallsyms]";
> +		probe.filename_idx =3D pprof_intern_str(c, filename);
> +		if (dso__has_build_id(dso)) {
> +			build_id__snprintf(dso__bid(dso), sbuild_id,
> +					   sizeof(sbuild_id));
> +			probe.build_id_idx =3D pprof_intern_str(c, sbuild_id);
> +		}
> +	}

[ ... ]

> +	probe.mapping_id =3D pprof_get_mapping(c, map);
> +	probe.address =3D ip;
> +	if (sym && sym->name && *sym->name) {
> +		s64 idx =3D pprof_intern_str(c, sym->name);

[Severity: Low]
Should mapping and symbol lookups be cached before formatting build IDs
and interning strings on every callchain frame?

pprof_get_location() runs on every frame of every sample and calls
pprof_get_mapping() unconditionally.  Each call invokes
build_id__snprintf() (which calls scnprintf() once per build-ID byte) and
hashes the full filename, build ID, and demangled symbol name before
probing loc_map, causing substantial CPU overhead on large profiles with
deep callchains.

[ ... ]

> +static int process_attr(const struct perf_tool *tool, union perf_event *=
event,
> +			struct evlist **pevlist)
> +{
> +	int err =3D perf_event__process_attr(tool, event, pevlist);
> +
> +	if (!err && *pevlist) {
> +		struct evsel *evsel =3D evlist__last(*pevlist);
> +
> +		callchain_param_setup(evlist__combined_sample_type(*pevlist),
> +				      perf_session__e_machine(evsel__session(evsel), NULL));
> +	}
> +	return err;
> +}

[Severity: Low]
Does calling callchain_param_setup() only from process_attr() miss
HEADER_ARCH in pipe mode?

In pipe mode, perf_event__synthesize_extra_attr() emits HEADER_ATTR
records before HEADER_FEATURE records.  When process_attr() runs,
env->arch is still unset, so perf_session__e_machine() falls back to the
host architecture.

For an aarch64 frame-pointer recording converted on a non-aarch64 host,
callchain_param_setup() leaves dwarf_callchain_users false, and
c.tool.feature uses perf_event__process_feature() directly without
re-running it.  Subsequent mmap and fork events then skip
unwind__prepare_access(), producing missing or duplicated leaf caller
frames.  Wrapping c.tool.feature to re-run callchain_param_setup() once
the evlist is populated fixes this.

[ ... ]

> +	ret =3D pprof_record_sample(c, sample->evsel->core.idx,
> +				  sample->period ? (s64)sample->period : 1);

[Severity: Low]
Can casting sample->period from u64 to s64 overflow on crafted or
corrupted perf.data files?

A sample->period above INT64_MAX becomes a negative weight, and
accumulating s->values[1 + ev_idx] +=3D period in pprof_record_sample()
triggers signed 64-bit integer overflow (undefined behavior) when two
large periods land on the same stack.  serialize_profile() also casts
u64 timestamps and attr.sample_period directly to s64.  Accumulating in
u64 or saturating to INT64_MAX avoids the undefined behavior.

[ ... ]

> +		pprof_buf__reset(&sub);
> +		pprof_buf__write_packed_uint64(&sub, PPROF_SAMPLE_LOCATION_ID,
> +					       s->loc_ids, s->nr_locs);
> +		pprof_buf__write_packed_uint64(&sub, PPROF_SAMPLE_VALUE,
> +					       (const u64 *)val_row,
> +					       1 + nr_active);
> +		pprof_buf__write_submsg(&outer, PPROF_PROFILE_SAMPLE, &sub);

[Severity: Low]
Could pprof_buf__write_packed_uint64() avoid allocating and freeing a
temporary buffer twice per unique stack?

pprof_buf__write_packed_uint64() initializes a fresh local struct
pprof_buf, realloc()s it while encoding varints, copies it into sub, and
frees it on every call.  On profiles with hundreds of thousands of unique
stacks, this causes two malloc/free cycles per stack instead of reusing a
scratch buffer or precomputing the packed varint length in a first pass.

[ ... ]

> +	perf_tool__init(&c.tool, /*ordered_events=3D*/true);
> +	c.tool.sample         =3D process_sample_event;
> +	c.tool.mmap           =3D perf_event__process_mmap;
> +	c.tool.mmap2          =3D perf_event__process_mmap2;
> +	c.tool.comm           =3D perf_event__process_comm;
> +	c.tool.exit           =3D perf_event__process_exit;
> +	c.tool.fork           =3D perf_event__process_fork;
> +	c.tool.ksymbol        =3D perf_event__process_ksymbol;
> +	c.tool.bpf            =3D perf_event__process_bpf;
> +	c.tool.text_poke      =3D perf_event__process_text_poke;
> +	c.tool.build_id       =3D perf_event__process_build_id;
> +	c.tool.id_index       =3D perf_event__process_id_index;
> +	c.tool.event_update   =3D perf_event__process_event_update;
> +	c.tool.attr           =3D process_attr;
> +	c.tool.feature        =3D perf_event__process_feature;
> +	c.tool.ordering_requires_timestamps =3D true;

[Severity: Medium]
Does leaving c.tool.tracing_data unset break pipe-mode conversion of
tracepoint events?

When perf record streams tracepoints over a pipe,
PERF_RECORD_HEADER_TRACING_DATA is followed immediately on the pipe fd by
event->tracing_data.size raw bytes, and perf_session__process_user_event()
expects tool->tracing_data() to consume them.  The default
process_event_synth_tracing_data_stub() reads 0 bytes and returns 0, so
the next perf_data__read() interprets the tracing payload as an event
header, desynchronizing the stream and aborting conversion.  Wiring
c.tool.tracing_data =3D perf_event__process_tracing_data (under
HAVE_LIBTRACEEVENT), as data-convert-json.c does, avoids this.

[Severity: Low]
Should c.tool.namespaces also be set to perf_event__process_namespaces?

Without it, PERF_RECORD_NAMESPACES events hit process_event_stub() and
never call thread__set_namespaces() -> __thread__reset_nsinfo().  If a
thread switches mount or PID namespaces via setns() or unshare() without
execve() after its nsinfo was lazily initialized, later mmap events
inherit the stale nsinfo and dso__load() fails to resolve symbols and
build IDs from the new namespace.

[ ... ]

> +	if (symbol__init(perf_session__env(session)) < 0) {
> +		pr_err("Symbol init error!\n");
> +		goto err_session;
> +	}

[Severity: Low]
Does bt_convert__perf2pprof() leak the state allocated by symbol__init()?

symbol__init() allocates vmlinux_path and its entries via
vmlinux_path__init(), and neither err_session nor run_builtin() calls
symbol__exit().  This triggers LeakSanitizer reports in ASan/LSan builds.

[ ... ]

> +	if (pprof_gz_open(&writer, output_name, opts->force) < 0)
> +		goto err_session;
> +	opened =3D true;

[Severity: Low]
Is a newly created output file left behind if gzdopen() fails inside
pprof_gz_open()?

pprof_gz_open() creates the file with open() before calling gzdopen().
If gzdopen() fails, it closes fd without unlinking path, and here
bt_convert__perf2pprof() jumps to err_session before setting
opened =3D true, so the empty file stays on disk and causes a subsequent
retry without --force to fail with EEXIST.

> +
> +	ret =3D perf_session__process_events(session);
> +	if (ret < 0 || c.err) {
> +		ret =3D ret ?: c.err;
> +		goto err_session;
> +	}

[Severity: Medium]
Does checking ret < 0 miss positive error returns from
__perf_session__process_pipe_events()?

In pipe mode, __perf_session__process_pipe_events() stores the header
byte count (+8) from perf_data__read() in err, and on a bad event header
size or realloc() failure jumps to out_err without overwriting err:

tools/perf/util/session.c:__perf_session__process_pipe_events() {
	...
	if (size < sizeof(struct perf_event_header)) {
		pr_err("bad event header size\n");
		goto out_err;
	}
	...
}

Because +8 is not negative, bt_convert__perf2pprof() treats the failed
pipe stream as success, writes a truncated pprof file instead of
unlinking it, and exits 0.  Checking ret !=3D 0 (and normalizing positive
returns to a negative errno) handles this.

[ ... ]

> +err_session:
> +	perf_session__delete(session);
> +	if (writer.gz)
> +		pprof_gz_close(&writer);
> +	if (ret && opened && strcmp(output_name, "-") !=3D 0)
> +		unlink(output_name);
> +err_exit:
> +	convert_pprof__exit(&c);
> +	return ret;

[Severity: Medium]
Can this unlink() delete /dev/null or other pre-existing special files
when --force is used?

With --force, pprof_gz_open() opens output_name with O_CREAT | O_WRONLY |
O_TRUNC, which succeeds on existing character devices like /dev/null,
FIFOs, and symlinks.  If event processing or serialization then fails
(for example, on a malformed perf.data run as root with -f --to-pprof
/dev/null), err_session unconditionally unlinks output_name.  Restricting
unlink() to newly created regular files (checking S_ISREG) avoids
removing special files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-perf-data-=
pprof-v1-0-c5c33b07f64d@uber.com?part=3D3
