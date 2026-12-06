Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598246;
	b=InRmpuxZPPpdQurOymDS1LnzTXsK09DBZJKV+ouDhbzEwJ84f3TnOwdx8MJjZDBaFPWW
	 1kJXxkrUUl4NzDr6/97GDV1AKH0RjWsSwJHa9yKz9Vu1J2N2mn6qbNHjMnL8BF5kTjiid
	 pBPy+GxagJPI9f4vhCJpbaudxNei7vELCei30vZtUAFKphMa6CD7Xv5wl7PbB8OaFppUF
	 Hts3W7Em9km3hK5++G0jKDfLuh5PXqch9JqH8aN5ttF2xTyHKNxFCVT9zAay3z0BSM+5Z
	 xZR7dDwbClsYov0Ztkt/dOVWJD4gIQcYSQzYAdovMVsvMpndB3oxh66rde8DjZgVaEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ol19oiHaUU47St5iIO2M+bOhwvA47HK6j+ImevnW9og=;
	b=rf3D00O3boswqvHr5rzDYPftCH3h2Z9bZXjaFuvFh7bqwPDVHyU0Uf1/i6H/cohqGqqx
	 9y4Ry7DC1fsppLvhHnf/EIZ1c0rTcDkABojqWzpgOpfs/4QRkYRvscMErxRnClTKMQPzp
	 D9IZ5nUEq4xdzebYBnuvvMwCOGUDfITqAbS4Xwuv88gw2tAOfa3VUFvzVoLFw5n5jLyNb
	 veVBvOKjdjzDCW6/d8GVA92VvJoUDDxx6B+eZ/+YhpGaOfJK417qb3i/c9d1jzmMGq/fz
	 LnYrGVUEKfZUnAkZohiP3EzNnxF5yoYUVtkjlGg4o7yo4sP2whHH5Y9UMuQ33D9TNbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgPu7KVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C154606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgPu7KVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CECC11F0092B;
	Sun,  6 Dec 2026 23:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598245;
	bh=ol19oiHaUU47St5iIO2M+bOhwvA47HK6j+ImevnW9og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VgPu7KVqMOMdt+ezNKEoK+PLWc/3t6T3pHs5ANaNG6woyh/vpkpg+l85jk88uX1T9
	 sg1PKC902Zqr9aPWemcHf2hctRjEKw5jTgH573isblroR0uoO4IfYXCHpwDwjFo3KN
	 URaIs+JL1mbyVCbO7mTzsUKtnU/00AznVUXDzBn1rz/tgLj5UVIJphzQaeGcOpc+vK
	 dolX7tj4CQXCvTNujma1PyxO/wz+lUaxrMmLtWzYaILIrAqneGCBdak51MExF6W8Mf
	 ge/X4MP3sYZRu76xDxY+Gx2x/rCaQjYkdrvya3Gvkv+4xApxFEHknRHHtpA1ShhRzt
	 whVJk15gGo8OQ==
Message-ID: <sashiko-outbox-252992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 11/21] perf dso: Pass binary type to
 dso__data_read_offset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-12-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-12-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:04:05 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf dso: stale binary type cached before map__load() breaks
  dso reads
--

commit 7dab3c00d8b5ff3e02dac036ef57949dd18d7f19
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Pass binary type to dso__data_read_offset()

This commit adds an enum dso_binary_type parameter to
dso__data_read_offset() and updates callers to pass a resolved or cached
binary type.

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index fffe3f8642500..385218f065a4d 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c
> @@ -1231,7 +1231,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
>  	map__load(al.map);
> =20
>  	offset =3D map__map_ip(al.map, start);
> -	len =3D dso__data_read_offset(dso, machine, offset, (u8 *)buffer,
> +	len =3D dso__data_read_offset(dso, machine, type, offset, (u8 *)buffer,
>  				    end - start + MAXINSN);
> =20
>  	*is64bit =3D dso__is_64_bit(dso);

[Severity: Medium]
Can type become stale across map__load(al.map) here?

grab_bb() caches type with dso__find_binary_type(dso) before calling
map__load(al.map).  Under perf inject --itrace, cmd_inject() sets
symbol_conf.lazy_load_kernel_maps before parse_options(), so kernel maps
reach this path unloaded.

dso__find_binary_type() then returns DSO_BINARY_TYPE__NOT_FOUND before
map__load() updates dso->binary_type to DSO_BINARY_TYPE__KCORE or
DSO_BINARY_TYPE__VMLINUX.  Passing the stale type to
dso__data_read_offset() fails the read and records DSO_DATA_STATUS_ERROR.

__cs_etm__mem_access(), intel_pt_walk_next_insn() (and
intel_pt_emulated_ptwrite()), and thread__memcpy() have the same
regression.  Re-fetching type with dso__find_binary_type(dso) after
map__load() would preserve the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D11
