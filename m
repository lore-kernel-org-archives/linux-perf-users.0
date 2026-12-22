Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963149;
	b=kTJXZjOOwUYSpLEDa1Bm4s0Kh1X0MwdK4/hUN7pqpz6h39uGtg38gm5X3hOncgMY69/T
	 j6HSsaGbIRtZlxL4WApLiVX3vB9ObtFpDDdRduvt2nnYyE2qE1HNm+VuKwv5GMswZChAG
	 UnILZkxrjgdQOUcFTZ5X2iBjCvXrBPcgzAiM+UwgMubsMoa7o6JcjDWTvNU677uIBnGwJ
	 l8O44R+tREwhgkeTesQUA9ZtaGwFX0+3ZHnz8Ts0kl8isAB7xZaag+sIKzw+NKe0pI4m7
	 CCDBJm2mNezmlSy/wRlhjlvKfe9slEICCLEro5NKzHV68JGSYBd4sGrTwf/txn4y9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tVvAmRJo296xt0xl/ez8ddQTNQj4g/WjYo8+sgUj8GI=;
	b=OF6gLp9DWoINUJQeUVSa910Z/unCsFreS6p1K8mXf2xqrHZpGvp+NYOKWny9QWsUOw5g
	 P6vQVHmmeiMKlVtnDECIx3t9c8h8LwLGRVm7Oa+1vd0AMkH2mfLOGL/B42gRYH/XtECre
	 3kMzAmH0KbxDnqGnQb85UB5GBNfZN/Sl4vuobxny975/ukU4Cvcje2mcfm1BLSVk0xwiI
	 Qfbm8DaIXxddO2FyQR8V66YWiLagZkQbzAWjCc5teFnhNKsIJ/jTSQy4LwpOVcsxnpOcS
	 vWwk6low0q7cLVLBc+DamjCDbd0ZN5PuZNFC+us+1lTOlJ4EfXFSKk7FNdQuQiqxwHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCicaNlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DECA606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCicaNlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FAC1F000D9;
	Tue, 22 Dec 2026 18:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963149;
	bh=tVvAmRJo296xt0xl/ez8ddQTNQj4g/WjYo8+sgUj8GI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCicaNljhMKgVA/e4URybQ0faesEdszm7im0XRSxVPohIp5/q1caUiKn+SEriZ3XK
	 Hy6vPYZF1sMaqRVZB1MbprmzK0tfoVfoSzT5+l6yXOQnKHLvdNMI5cdcHOs74oY4S/
	 PlVKpMS3rEcWcdZxP9mzgyJnnA3uUAQXwNMm6yCBFW9SyRMgJkRO8PCxCjHOpguwbj
	 zn1LVIoh9xznOaeLHEOIldz7Bd5IorcVYvSejJ2cIfbe8VJDoaGNJl4TVWnP1IrqoP
	 EnUDNL+H7dRXH6rcjqMZGn/Nx4Yb4y+j15TywM0WSTEBXTt6XUXc6gYFNkz6CpRVrv
	 fb526hJvfuLwQ==
Message-ID: <sashiko-outbox-284785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] perf dso: Fall back to a debug file that only
 has .debug_frame
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <07701a29-e115-429a-8e8a-1eebd6ea84f5@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <07701a29-e115-429a-8e8a-1eebd6ea84f5@gmail.com>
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
Date: Tue, 22 Dec 2026 18:12:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: redundant ELF open/mmap scans in
  dso__classify_debuginfo_file()
--

commit f7009b81d588740b0d24c9ec4db73af28f32813a
Author: Dhruva Gole <goledhruva@gmail.com>

perf dso: Fall back to a debug file that only has .debug_frame

This commit classifies debug info candidates into full (.debug_info) and
unwind-only (.debug_frame) levels, caching a .debug_frame-only file as a
fallback when no full debug info is found so debuginfo__new() can skip it.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 14c0603e575c3..bf0e96c23cacb 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> -static bool dso__is_debuginfo_file(struct dso *dso, const char *path)
> +static enum dso_dbginfo_level dso__classify_debuginfo_file(struct dso *d=
so,
> +							   const char *path)
>  {
>  	const struct build_id *dso_bid =3D dso__bid(dso), *longer;
>  	struct build_id bid =3D { .size =3D 0, };
> +	enum dso_dbginfo_level level;
>  	size_t len;
> =20
> -	if (!filename__has_section(path, ".debug_info") &&
> -	    !filename__has_section(path, ".zdebug_info"))
> -		return false;
> +	if (filename__has_section(path, ".debug_info") ||
> +	    filename__has_section(path, ".zdebug_info"))
> +		level =3D DSO_DBGINFO_FULL;
> +	else if (filename__has_section(path, ".debug_frame") ||
> +		 filename__has_section(path, ".zdebug_frame"))
> +		level =3D DSO_DBGINFO_DEBUG_FRAME_ONLY;
> +	else
> +		return DSO_DBGINFO_NONE;
> =20
>  	if (!dso__has_build_id(dso) || symbol_conf.ignore_vmlinux_buildid ||
>  	    filename__read_build_id(path, &bid) <=3D 0)
> -		return true;
> +		return level;

[ ... ]

>  	for (type =3D dbginfo_types; *type !=3D DSO_BINARY_TYPE__NOT_FOUND; typ=
e++) {
>  		path =3D dso__get_filename(dso, "", &decomp, *type);
>  		if (path =3D=3D NULL)
>  			continue;
> =20
> -		found =3D dso__is_debuginfo_file(dso, path);
> +		level =3D dso__classify_debuginfo_file(dso, path);
>  		dso__put_filename(dso, path, decomp);
> -		if (found)
> +
> +		if (level =3D=3D DSO_DBGINFO_FULL)
>  			break;
> +
> +		if (level =3D=3D DSO_DBGINFO_DEBUG_FRAME_ONLY &&
> +		    debug_frame_type =3D=3D DSO_BINARY_TYPE__NOT_FOUND)
> +			debug_frame_type =3D *type;
>  	}

[Severity: Low]
Can dso__classify_debuginfo_file() inspect each candidate ELF file in a
single open instead of up to five?

Each filename__has_section() call opens, mmaps, linearly scans all section
headers, unmaps, and closes the file.  For a stripped DSO lacking .debug_in=
fo,
this runs up to four full cycles per candidate, plus another in
filename__read_build_id() when .debug_frame or .zdebug_frame is present.

In dso__find_dbginfo_type(), the loop also re-checks dso__symtab_type(dso)
when it recurs in dbginfo_types[], and keeps probing .debug_frame and readi=
ng
build-ids even after debug_frame_type is already set.

During runs like perf annotate --data-type across many stripped DSOs (via
hist_entry__get_data_type() -> dso__debuginfo()), this multiplies the ELF
open and scan overhead.

Opening each candidate once to check the sections and build-id, while
skipping dso__symtab_type(dso) and redundant .debug_frame probes once
debug_frame_type is set, would avoid the repeated scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D4
