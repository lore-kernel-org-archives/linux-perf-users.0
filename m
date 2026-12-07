Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672296;
	b=Q7SU1dZAyLoMF8hGdMDOQnOAM0YegV9hAVp4QpmeaTsyAXh68N7/yGneeybSR7RnvLFl
	 Gd9+ZTpzzAfOVNwTWJyZgGGvttCJYbynLQMJf9gYKU/u6DyrjUOGpcddq6Q6bUm7+eslL
	 EMkoNben+AxkguZkyO5Zm5/dsI586yhUd9m78steLSipaD1c2zLz+7ComilcoVM4jAYjf
	 oLq1M9loqy1R55OqcaX3vzc7gAsGB9VgLp1sbDEb3I2++8CGq3sX9HiHqqEOluVu73qu+
	 dl70T+x3jwkbTA9lt6S5O8jR7S27rNsywu7VYcUKWB/bmOiBx6BfJxu1uxuRolmdBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tzpLIX6mAtuHSfJhCrn2jtLGI9u5X/9NtSLq1rPukoc=;
	b=3c/+4NCH5T7RoyAgDtFcotRCQeGI/nHrm7j8EiexYVXu8Ah36Rtxm1hyXnOcw+IDwqz+
	 5F87Kj9wCGhxjt3jN6+HzuLOdi/ehuPePYUEiNIeQ0Ykm0aR/AQ5Eq4Gf/y7IPIlaPfas
	 uXSRANyo0h/2BkqyvjtsJDn6Q4EKbbmndN4y7kew4kI1IGM8drXgUzS1VKNnCV7ALUvoF
	 R0difFLV9AwksbUINAhLNMD0nfReMQuxkNn6uzYLvOfuagbah1ccLX/BbMTUFnQSd5JAQ
	 Q7ndGkncoPKinOMOK3EEWf9qFm5MI4tWH5Oop/DLp92wVpHu7M7J/usX0k9lKynL1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhWyZKGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C22C606A334
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhWyZKGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673E31F00A11;
	Mon,  7 Dec 2026 19:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672296;
	bh=tzpLIX6mAtuHSfJhCrn2jtLGI9u5X/9NtSLq1rPukoc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NhWyZKGtIdaWSMvImvhvpPWBZDKZvGroDn++bB98h8WbmKYSQJQNMCYbZOkrb6dLR
	 38Q2wt3cEztaQLrymvWlyPsPyiR5g2hdfhBhmqUwonJdlKTMG5uew0SXxlx3pFt3Ux
	 I24XCwdNMREfiQg7PuXOP56IRa6dqPsm08qrM+Yrr4RivvCW8TuVLnh9qmfunz7FQ/
	 VO39RJdxHPStEWTzwDRM1YfU9Pwedcl+fvl5T2ECyPaWzapvzV6lDq1yVfpB5KHqTJ
	 vVJ43MMN2/O3y5BlV9N7Z1ZuTs/EIrHw0Tfyelua8V/e0IgQd05poVABOr7dOh+0JR
	 3oPMl1cD/knwQ==
Message-ID: <sashiko-outbox-254905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] perf annotate: Pass the annotated map_symbol to
 the data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207184316.2232-2-acme@kernel.org>
References: <20261207184316.2232-1-acme@kernel.org>
 <20261207184316.2232-2-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:38:16 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf annotate: symbol__annotate_fprintf2() still uses he->ms
  instead of ams
- [Low] perf annotate: __hist_entry__get_data_type() uses he->cpumode
  for apd->ams
--

commit 6bc3a6a5bf31d37b8bc0fb7a59bcae1d6b037013
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate: Pass the annotated map_symbol to the data type resolution

This commit adds a map_symbol pointer (ams) to struct annotation_print_data
and passes it into __hist_entry__get_data_type() so that data type resoluti=
on
uses the symbol being annotated rather than he->ms.

Link: https://lore.kernel.org/r/sashiko-outbox-251559@kernel.org

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 86a4beec6528e..ebf183df593dd 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c
[ ... ]
> @@ -1518,6 +1520,7 @@ int map_symbol__annotation_dump(struct map_symbol *=
ms, struct evsel *evsel,
>  	FILE *fp;
>  	struct annotation_print_data apd =3D {
>  		.he =3D he,
> +		.ams =3D ms,
>  		.evsel =3D evsel,
>  	};

[Severity: Medium]
Should symbol__annotate_fprintf2() also be updated to resolve apd->arch and
apd->dbg from apd->ams instead of apd->he->ms?

tools/perf/util/annotate.c:symbol__annotate_fprintf2() {
	...
	if (annotate_opts.code_with_type) {
		map_symbol__get_arch(&apd->he->ms, &apd->arch);
		apd->dbg =3D dso__debuginfo(map__dso(apd->he->ms.map));
	}
	...
}

When dumping an annotated callchain frame from the TUI with 'P' while
code_with_type is enabled, map_symbol__annotation_dump() passes a different
ms in apd.ams than browser->he->ms.  disasm_line__snprint_type_info() now
pairs apd->ams with apd->dbg loaded from he->ms, so cross-DSO dumps look up
types in the wrong DWARF and populate dso__global_vars() for apd->ams's DSO
with DIE offsets from he->ms's DSO.

If he->ms.map is NULL (for example, an unmapped leaf sample with a mapped
callchain frame), map__dso(apd->he->ms.map) hits a NULL pointer dereference.
Ignoring map_symbol__get_arch() failure also leaves apd->arch NULL, which
annotate_get_insn_location() dereferences unconditionally when apd->dbg is
non-NULL.

Checking apd->ams->map !=3D NULL and only loading apd->dbg when
map_symbol__get_arch(apd->ams, &apd->arch) succeeds would avoid all three.

[ ... ]

> @@ -2840,17 +2845,21 @@ void debuginfo_cache__delete(void)
>  }
> =20
>  static struct annotated_data_type *
> -__hist_entry__get_data_type(struct hist_entry *he, const struct arch *ar=
ch,
> -			    struct debuginfo *dbg, struct disasm_line *dl,
> -			    int *type_offset)
> +__hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
> +			    const struct arch *arch, struct debuginfo *dbg,
> +			    struct disasm_line *dl, int *type_offset)
>  {
> -	struct map_symbol *ms =3D &he->ms;
>  	struct annotated_insn_loc loc;
>  	struct annotated_op_loc *op_loc;
>  	struct annotated_data_type *mem_type;
>  	struct annotated_item_stat *istat;
>  	int i;
> =20
> +	if (ms->map =3D=3D NULL || ms->sym =3D=3D NULL) {
> +		ann_data_stat.no_sym++;
> +		return NULL;
> +	}

[Severity: Low]
Does __hist_entry__get_data_type() still leave a privilege-domain mismatch
by populating dloc.cpumode from he->cpumode while dloc.ms and dloc.ip come
from ms?

When annotating a kernel callchain frame under a userspace hist_entry with
--code-with-type, get_global_var_info() passes dloc->cpumode to
thread__find_symbol_fb().  On x86_64 kernels with zero-based .data..percpu,
per-CPU offsets fall below machine->kernel_start, so machine__addr_cpumode()
keeps PERF_RECORD_MISC_USER and thread__find_map_fb() never falls back to
kernel maps.

This causes global and per-CPU variable lookups to fail or match an
unrelated userspace symbol, and the wrong result can be cached in
dso__global_vars().  Deriving dloc.cpumode from ms (via
dso__kernel(map__dso(ms->map)) and host/guest state) instead of he->cpumode
would keep dloc consistent with the annotated symbol.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207184316.2232=
-1-acme@kernel.org?part=3D1
