Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598367;
	b=YjFgA7TtS1eArALqbph3J5bUlCvoMhKKhTFJXL8FYhkoJNzBKniSSK7OKOEttJ9wjp4H
	 la6cZj6YpsCq2KIMjfRC0JN6EYA30XeV6lQp55qxYHFjzqL69ABVxyA9YMOrrUJHGb4P5
	 ig5hm5QrAhOfrCjg6VKvwh/3sy/5gpbeSacgVE4bg2StH5SptoY402ESPQVFyu7lstt3x
	 52JqcqrRRqB5P0tg9k9Ty4SIdPFntoqLfch1US9AKtY/RpDvzdLy5r8IhvWPKTfsbVyqI
	 kyumkW6K/67oyHdHjNV0JNbUGJ9SBMIPGClR1SZfk7mDVTu5peXdCbD3HXJ4afCnKEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+1x6q8jis/j7UHcOXTeDU65oKsR2SYeRGU7qI6o5umA=;
	b=RsPreDHO6NU1IhQ2L89vbLswfRKk0XbxuBUniXOYazMQ7BhJOxGBrhhKXGHIAPUPjbvE
	 K27nsV+xnOJL3LKTwFtyZ11VPn8i/uOtFJl3v3ZbWxdFTIn2UTgffDsi/z3eOAXj2LLA4
	 T+kgt9XLr64hDtvxRfDipyBLYNdm9/N8L8MeAK0PAnhaJLX8Y7EbmIsqA6mBztqVTr0dy
	 gCIo29P6JMmaofyi/3Mh76R5RbVaREdG9Ze52n0AzzccIMHBeavIo693XpNmvrCUigGIx
	 /rK4zNBrm0O8Bnxl/6bp1zZAtYGFEGCdIQ/b9P0MuZLk+JZ9+aExHDXh7GGD4HnoI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw88J0QO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF5A606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw88J0QO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED1E1F0092B;
	Sun,  6 Dec 2026 23:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598366;
	bh=+1x6q8jis/j7UHcOXTeDU65oKsR2SYeRGU7qI6o5umA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lw88J0QOGg1Il6F61+3ddKnIDDTf4yRsImyx16O6P0qzPJyXbXtLic83DBnd6V/Ds
	 Swr0LCg3JRJr7LfphRiwm3/GM9Oopv/A1XzxQWvyl06RZZDhoj0lcFlEphv8D0rPkH
	 dKN1kjxSWGEF6MUgDR85lPH/77aeA0BHs559TY181AzsjuZG9S+H0CCFvpMYdhpOIv
	 b+SwJRC2o7evW+Dd9Z5Th06KBUQBk1+5VeVRGu3fvdxXGxkrg5HLFe7IaXRmsCFgjR
	 6cHZjmzizAX/NlkvFBku7V4qquZaZONl7jPOfIYr6kGyV80Rpd83DGZRzKCOgxrywy
	 17K6OYU3U8Cwg==
Message-ID: <sashiko-outbox-252997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 02/21] perf dso: Add dso__data_status() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-3-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-3-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:06:06 +0000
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
- [Medium] perf dso: dso__find_binary_type() before map__load() breaks
  DSO lookup
- [Medium] perf dso: dso__find_binary_type() adds hot-path mutexes in
  trace decoders
--

commit e27485feaf673f006094cacab29a7300be4d7962
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Add dso__data_status() helper

This commit introduces a dso__data_status() helper taking enum
dso_binary_type and converts callers to pass the type returned by
dso__find_binary_type() instead of reading dso__data(dso)->status directly.

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 232dbe5325200..fffe3f8642500 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c

[ ... ]

> @@ -1220,8 +1221,8 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
>  		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
>  		goto out;
>  	}
> -	dso__find_binary_type(dso);
> -	if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR) {
> +	type =3D dso__find_binary_type(dso);
> +	if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR) {
>  		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
>  		goto out;
>  	}

[Severity: Medium]
Can calling dso__find_binary_type() before map__load() permanently break
DSO lookup here?

dso__find_binary_type_locked() uses dso__symtab_type(dso) as its fallback
after DSO_BINARY_TYPE__BUILD_ID_CACHE and DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
and latches dso__set_bintype_searched(dso) on the first call. Neither
dso__set_symtab_type() nor dso__load() clears bintype_searched.

Before map__load(al.map) runs, dso__symtab_type(dso) is still
DSO_BINARY_TYPE__NOT_FOUND for an unloaded user DSO. If the binary is only
reachable via symtab_type (such as debuginfo or debuglink), calling
dso__find_binary_type() early latches DSO_BINARY_TYPE__NOT_FOUND, causing
later open_dso() calls to fail with DSO_DATA_STATUS_ERROR even after
map__load() populates symtab_type.

Similarly, for an unloaded kernel DSO with symbol_conf.lazy_load_kernel_maps
set (as in perf inject --itrace), dso__binary_type(dso) is still
DSO_BINARY_TYPE__NOT_FOUND before map__load(), bypassing the kernel
early-return switch in dso__find_binary_type_locked() and latching the wrong
type. __cs_etm__mem_access(), intel_pt_walk_next_insn(), and thread__memcpy=
()
have the same ordering regression.

[ ... ]

> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 49bba0d59bed6..663d83cd5dda0 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c

[ ... ]

> @@ -822,9 +823,9 @@ static int intel_pt_walk_next_insn(struct intel_pt_in=
sn *intel_pt_insn,
>  			goto out_ret;
>  		}
>  		dso =3D map__dso(al.map);
> -		dso__find_binary_type(dso);
> +		type =3D dso__find_binary_type(dso);
> =20
> -		if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR &&
> +		if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR &&
>  		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {
>  			ret =3D -ENOENT;
>  			goto out_ret;

[Severity: Medium]
Does calling dso__find_binary_type() here add two mutex lock/unlock pairs
to every basic block step during trace decoding?

Previously, intel_pt_walk_next_insn() read dso__data(dso)->status locklessly
and hit intel_pt_cache_lookup() with no mutex acquisitions in steady state.
Now every call invokes dso__find_binary_type(), which unconditionally takes
the global dso__data_open_lock and then the per-DSO dso__lock(dso) inside
__dso__find_binary_type() just to check dso__bintype_searched(dso).

Unlike down_read(), mutex_lock() always calls pthread_mutex_lock() even
when perf_singlethreaded is true. __cs_etm__mem_access(), grab_bb(), and
thread__memcpy() hit the same per-call locking overhead; a lockless fast
path for already-searched DSOs would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D2
