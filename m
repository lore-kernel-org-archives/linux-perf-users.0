Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408121;
	b=JDDP+i/gojdc1d03v3K73tBX1j1hrRMvrffDm7b4On7BD+35JCVVMp9sKKLLtM6RrYOo
	 5/pYZuyDMZ+nLA4vc+XqouiPEcGCWrvLpPMT++EbQxh/u7jYinSJ83aiDE0WbbFcPPB5e
	 eVecHthuI6PbWAnSkJy0bTQcno3PH3pJ7mhryZnt+2Z03oSscon7N2AYEkkAhVF/S3oUk
	 iTiABe4eXSOJ6WZ0W51C97iYnp8mQAxg/9T0SZnYw21rnibDBb6NeqsrbaEV9rbTLuZtt
	 hRaKjzafzWJz32lQwhSrcUEut3wqTFnp5/4ipRtsbAuZR2V7imPS8sjxgDLliXiV6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NFbY3jLYnqWShvlEtEAmnAzfu1ZnkOmU/OeHf4570Vc=;
	b=kKU3hQwllx84MAzM+JQCV8khaWqOqAoPmJ+z7LDgqeKU0YEXscosQckEKLtyY9U8iARF
	 WHRPs3ltI7mB1XbYqbt7EcSaLuovG7UTbzcdUVS+Wh7OmLW+edajCZuCO/epnBUAMId+2
	 ljcOTO+zbwDeY2bwGY8GATVBTILDqnieZz0YdQjscoH4dAQSjVomqfJjJqv9A3Z2A/XiW
	 LM6KzhLA26hEKhST8fqo5O9Nh7l4zirJqoWgNw2eGtEPMo3kLY7NHBknhPRcdk2ldaZbO
	 ZFly3ZzBZzWK2Gf5zEQj/jCWzlnCQUXafSZwV3AsLdxbCBsCXRMwPDgv5sbX4oHPvBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDdaOLFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5B9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDdaOLFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E977B1F00936;
	Wed, 16 Dec 2026 08:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408121;
	bh=NFbY3jLYnqWShvlEtEAmnAzfu1ZnkOmU/OeHf4570Vc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RDdaOLFeU/eSg8W3z03T/ddUJkMjcHly1fWgMOvdBvStHmTd+urSQssacN2jZrxax
	 tGncvZKOro7lcxcdOI7S8CgtMAkmQHexBC7XFxorLcml5EXl8BpQAgr07MWsKc2f5v
	 EUuoX9JIyTyKsfom3JkVqW8X+OAPmUizwTc9GkOdPNFS6vZU2uL81vICZXCORhnnbz
	 +UHc/P707CW7dqDX3qsYcMKbIqa3/PuxE+CjgFEGg5uUzD32GN6pVvvpXo+7b76hV3
	 sIULpLOxAAyzjrcgOcPmcpd9H7lZKQAeyMrgcTDEwEGzSrKmbow3Yoei9H5wIF8a42
	 6mXD5fohcvL7w==
Message-ID: <sashiko-outbox-272432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 17/24] perf unwind-libdw: Refcount Dwfl_Module dso
 userdata and synchronize invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216055313.281856-18-irogers@google.com>
References: <20261216055313.281856-1-irogers@google.com>
 <20261216055313.281856-18-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:02:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf maps: map__overlap_invalidates_dwfl() thrashes Dwfl on
  perf map overlaps
- [Low] perf maps: map__overlap_invalidates_dwfl() misses //, [, and
  //anon BSS
--

commit ad485053ff8f29b4936fe5288faecbed10701f81
Author: Ian Rogers <irogers@google.com>

perf unwind-libdw: Refcount Dwfl_Module dso userdata and synchronize invali=
dation

This commit refcounts the struct dso pointers stored in Dwfl_Module userdat=
a,
guards maps->libdw_addr_space_dwfl with maps__lock() and a generation count=
er,
and invalidates cached Dwfl state on overlapping map insertions.

> diff --git a/tools/perf/util/maps.c b/tools/perf/util/maps.c
> index 770ce43a4ce3c..90c8d805e148a 100644
> --- a/tools/perf/util/maps.c
> +++ b/tools/perf/util/maps.c
[ ... ]
> @@ -238,14 +240,85 @@ void maps__set_e_machine(struct maps *maps, uint16_=
t e_machine)
[ ... ]
> +static bool map__overlap_invalidates_dwfl(const struct map *pos, const s=
truct map *new)
> +{
> +	const struct dso *pos_dso =3D map__dso(pos);
> +	const struct dso *new_dso =3D map__dso(new);
> +	const char *name;
> +
> +	if (!pos_dso)
> +		return false;
> +	name =3D dso__long_name(pos_dso);
> +	if (!name || (name[0] =3D=3D '[' && !dso__is_vdso(pos_dso)) ||
> +	    !strncmp(name, "//", 2))
> +		return false;

[Severity: Low]
Can this prefix filter skip Dwfl invalidation for mappings that
__report_module() did report?

Under --mmap-data, an ELF shared object's .bss tail is mapped as //anon
while dwfl_report_elf() covers the full PT_LOAD span including .bss.  If
the ELF is unmapped and a new ELF is mapped over that //anon VMA, this
returns false and leaves a stale Dwfl_Module, breaking DWARF unwinding.

In addition, !strncmp(name, "//", 2) is broader than is_anon_memory() and
skips regular-file paths starting with //, and __dso__build_id_filename()
resolves build-id-backed MMAP2 records without checking the name prefix so
[ or // names with a build-id also escape invalidation.

> +	if (RC_CHK_EQUAL(pos_dso, new_dso) &&
> +	    strncmp(name, "/tmp/jitted-", 12) !=3D 0 &&
> +	    map__start(pos) - map__pgoff(pos) =3D=3D map__start(new) - map__pgo=
ff(new))
> +		return false;
> +	return true;
> +}

[Severity: Medium]
Does map__overlap_invalidates_dwfl() still thrash the process Dwfl cache
on JIT and W^X workloads?

In map__new(), anonymous and no-dso PROT_EXEC mappings (//anon, [heap],
/dev/zero, /SYSV*) are renamed to /tmp/perf-<pid>.map before creating the
DSO, bypassing the [ and // checks here.

Under perf inject --jit, each jitted-<pid>-<n>.so MMAP2 overlaps
/tmp/perf-<pid>.map with a different DSO, flushing the whole process Dwfl
on every compiled function and regressing the speedup from 6b2658b3f36a
("perf unwind-libdw: Don't discard loaded ELF/DWARF after every unwind").

On W^X mprotect(..., PROT_EXEC) splits of synthesized anonymous VMAs,
/proc/<pid>/maps sets pgoff to 0 whereas kernel PERF_RECORD_MMAP2 sets
pgoff to vm_start, so the start - pgoff comparison mismatches and defeats
the same-DSO exemption.

Finally, maps__fixup_overlap_and_insert() tears down the entire Dwfl
without checking whether a Dwfl_Module overlapping [map__start(pos),
map__end(pos)) is actually cached in maps->libdw_addr_space_dwfl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216055313.2818=
56-1-irogers@google.com?part=3D17
