Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598974;
	b=W3AJeXayzqFbA07DhuGsjGsA0Mv9SDADxSqQy6Gne5VCyGgS4hsOjsUPr6RrrObOFx45
	 WFWzkByzGXfHhHxLkKG3WuGaKhi5jKyRar4oJX0SWRqDJjWJLaMPYrI62FZAEyWvYcDFt
	 a+t6CGUw+bElnI83Gl2hdah3eCdc+evrTZUD6iVQK8KZgkxbqGWnq1gJGRPjwuz4bkQMR
	 AEokOFVIOwkgh4WtQfmgVFx+vONW9++P6gPe6ac7iiMR2l8ahm0Az95tC1yLvdsnCcVRW
	 s4ZhZW4eSu6TxMFTQATyrkdlFpMnqJMCaUBUv+fBg1rYGalLFiku7I/hCJhKOxmtkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Qbgquja23HsNu6z2YpQwCRG/a8MTGyiBMfZlV0SlEO8=;
	b=oqIT0gQZMDwq4PP4ZKqBw035rumARPrYAEifZqypf4fqbjT23u0IJ2A64gNJtW6FFDr0
	 H1z+ubphv42vJn0H2tib8/st7qwt7XKIPlKlOn55OQGeJB/paP/MB/1D37A63G1rgslLZ
	 UDWNSwV/h2rS1OL8o3kmvfMvjlV1uyKPwQKZ25+b4gH9Fq4Y4o7UMGXGNHZC/OWTkA+DX
	 oz8me6qYt6eRzkt5Ys9OPt5DDBX9VvKtzO878WKIrXi2pHRm7a358UTShAe3ZcYKutCFO
	 1YELN88zvyzetgedGFpSK/Y5wr2NbDq5mviw3J1+D/OHE64JsvpaMluSD+AOTrqLzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RfL6uW/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C6D606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfL6uW/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4109E1F0092B;
	Sun,  6 Dec 2026 23:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598974;
	bh=Qbgquja23HsNu6z2YpQwCRG/a8MTGyiBMfZlV0SlEO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RfL6uW/GdOvJTp13TM6p11GxI6CGdfzSsLSiEZIsDspaXTa/eQ4UJqZTKoNxMA7iq
	 jH04eOTSAaeyV11tjXCc3scbGUIxWBZ7jMmftQ9kYw8Y/G+4vzEUFwHbHGVDLLxpoZ
	 3vndFapGl9hxR5Uhv7m8S+fRuINDG5HT8WvZfI/ng6ODpVuiqj0Y7CcCkITVoInCmK
	 e+xQzwnXqvH49WgT7jtsusF+MfJiw0+q4By5cyp5pz4GXKUM2K78S+GojUgl8NA3CJ
	 +w34w9X6PjsegFcwLhIxecoA2qqAqUiXL2L7JBVXRDYA2erlA9k7VmlfOMObFeBADK
	 lhhpWL9j+ULvQ==
Message-ID: <sashiko-outbox-253010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 15/21] perf dso: Reuse resolved binary_type in unwind
 and intel-pt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-16-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-16-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:16:13 +0000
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
- [Medium] perf intel-pt: stale binary_type cached before map__load()
- [Medium] perf: dso__find_binary_type() still locks on unwind and
  intel-pt hot paths
- [Low] perf unwind: lockless dso__binary_type() bitfield reads race in
  perf top
--

commit 024c9d3c939127b2c73a2b6b6cd16fd25cd2de75
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Reuse resolved binary_type in unwind and intel-pt

This commit calls dso__find_binary_type() once in
__libunwind__find_proc_info() and switches its unwind spec helpers, as
well as intel_pt_cache_size(), to use the lockless dso__binary_type()
accessor.

> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 16f1052445490..870920e5cc6c6 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *d=
so,
>  {
>  	off_t size;
> =20
> -	size =3D dso__data_size(dso, machine, dso__find_binary_type(dso));
> +	/* intel_pt_walk_next_insn() already called dso__find_binary_type(). */
> +	size =3D dso__data_size(dso, machine, dso__binary_type(dso));
>  	size /=3D intel_pt_cache_divisor();
>  	if (size < 1000)
>  		return 10;

[Severity: Medium]
Can dso__binary_type(dso) still be DSO_BINARY_TYPE__NOT_FOUND or stale
here when the kernel map has not been loaded yet?

intel_pt_walk_next_insn() calls dso__find_binary_type(dso) before
map__load(al.map).  When kernel maps are loaded lazily (for example under
perf inject --itrace, which sets symbol_conf.lazy_load_kernel_maps) and
the kernel DSO is backed by kcore or vmlinux_path, dso__find_binary_type()
returns DSO_BINARY_TYPE__NOT_FOUND.  If intel_pt_cache_lookup() then calls
intel_pt_cache_size() before map__load(), dso__data_size() fails and
permanently sizes the auxtrace cache to 10 bits.

After map__load(al.map) runs and dso__load_kcore() or dso__load_vmlinux()
updates dso->binary_type, intel_pt_walk_next_insn() still passes its stale
local type to dso__data_read_offset(), failing instruction decoding with
-EINVAL.  Similarly, on the to_ip !=3D 0 path, if map__load() changes
binary_type to VMLINUX or GUEST_VMLINUX, intel_pt_cache_size() reads the
updated type while dso__data_read_offset() used the earlier one, opening a
duplicate dso_data_entry and file descriptor.

The same stale-type-across-map__load() pattern also exists in grab_bb() in
tools/perf/builtin-script.c and thread__memcpy() in
tools/perf/util/thread.c.

> diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-=
libunwind.c
> index e936414d69053..40a534a277b2c 100644
> --- a/tools/perf/util/unwind-libunwind.c
> +++ b/tools/perf/util/unwind-libunwind.c
> @@ -181,7 +181,8 @@ static int unwind_spec_ehframe(struct dso *dso, struc=
t machine *machine,
>  	u8 *end =3D (u8 *) &hdr.data;
>  	ssize_t r;
> =20
> -	r =3D dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
> +	/* __libunwind__find_proc_info() already resolved binary_type. */
> +	r =3D dso__data_read_offset(dso, machine, dso__binary_type(dso),
>  				  offset, (u8 *) &hdr, sizeof(hdr));
>  	if (r !=3D sizeof(hdr))
>  		return -EINVAL;
> @@ -246,7 +247,8 @@ static int read_unwind_spec_eh_frame(struct dso *dso,=
 struct unwind_info *ui,
>  	int ret, fd;
> =20
>  	if (dso__data(dso)->eh_frame_hdr_offset =3D=3D 0) {
> -		if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &f=
d))
> +		/* __libunwind__find_proc_info() already resolved binary_type. */
> +		if (!dso__data_get_fd(dso, ui->machine, dso__binary_type(dso), &fd))
>  			return -EINVAL;
> =20
>  		/* Check the .eh_frame section for unwinding info */
> @@ -296,7 +298,8 @@ static int read_unwind_spec_debug_frame(struct dso *d=
so,
>  	 *    has to be pointed by symsrc_filename
>  	 */
>  	if (ofs =3D=3D 0) {
> -		if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
> +		/* __libunwind__find_proc_info() already resolved binary_type. */
> +		if (dso__data_get_fd(dso, machine, dso__binary_type(dso), &fd)) {
>  			ofs =3D elf_section_offset(fd, ".debug_frame");
>  			dso__data_put_fd(dso);
>  		}

[Severity: Low]
Can these lockless dso__binary_type(dso) reads race with concurrent
bitfield writers in perf top?

In tools/perf/util/dso.h, binary_type:8 shares a 32-bit bitfield storage
unit with dbginfo_type:8 and has_srcline:1.  During perf top --call-graph
dwarf, process_thread unwinds samples while display_thread_tui or
display_thread updates dbginfo_type (via dso__debuginfo()) or has_srcline
(via __get_srcline()) under dso__lock(dso):

process_thread                     display_thread_tui
__libunwind__find_proc_info()      __hist_entry__tui_annotate()
  ...                                dso__debuginfo()
    unwind_spec_ehframe()              mutex_lock(dso__lock(dso))
      dso__binary_type(dso)            dso__find_dbginfo_type()
        <-- data race                    writes dbginfo_type:8

Under C11 bitfield rules and ThreadSanitizer, reading binary_type:8
without dso__lock(dso) while another thread writes a sibling bitfield in
the same storage unit is a data race.  Since __libunwind__find_proc_info()
already stores the resolved type locally and is the only caller of these
three static helpers, passing type as a parameter would avoid the lockless
bitfield reads.

[ ... ]

> @@ -417,6 +421,9 @@ int __libunwind__find_proc_info(void *as, uint64_t ip=
, void *pi, int need_unwind
> =20
>  	pr_debug3("unwind: find_proc_info dso %s\n", dso__name(dso));
> =20
> +	/* Resolve binary_type once for unwind spec and frame helpers. */
> +	type =3D dso__find_binary_type(dso);
> +
>  	/* Check the .eh_frame section for unwinding info */
>  	if (!read_unwind_spec_eh_frame(dso, ui, &table_data, &segbase, &fde_cou=
nt)) {

[Severity: Medium]
Does this actually remove the dso__find_binary_type() locking overhead on
the steady-state unwind and intel-pt hot paths?

Once eh_frame_hdr_offset is cached, read_unwind_spec_eh_frame() skips
dso__data_get_fd() and only calls unwind_spec_ehframe(), so hoisting
dso__find_binary_type(dso) here saves zero calls per unwound frame.  At
the same time, access_dso_mem() still calls dso__find_binary_type(dso) on
every DSO word read during .eh_frame_hdr search and CIE/FDE parsing.

In tools/perf/util/intel-pt.c, intel_pt_cache_size() only runs once per
DSO, while intel_pt_walk_next_insn() still calls dso__find_binary_type()
on every basic-block walk before the intel_pt_cache_lookup() fast path,
acquiring global dso__data_open_lock and dso__lock(dso) on every
instruction cache hit where no locks were taken before this series.

Adding a lockless fast path inside dso__find_binary_type() once
bintype_searched is published with release/acquire semantics would
eliminate this locking across all hot-path callers without relying on
caller-side comments.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D15
