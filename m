Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684838;
	b=h+h3TlR/+8dYHmeJ+QkTvVAprr1vaT25N2prVhfCbj+/q/R7NPHvLFu5NevHbzne+Hl8
	 SNfo/69e03u6eVEa5fgt7MryowXK6+zOiBTzCfVHBYJL1YCf+/f0ZYqpqCyEKnzUEJR8+
	 7uKLw0TCOjpP9j9+4i/Y5wYfRQmtkZYHicgKoCp8OHezpdSlvDYeOSrHP1FfQJdL26R8g
	 N00yPssHBqukLdGfLkSF+GgNPtNhN6A3IKhfajrSQPk9t9NJ3xkUl4bKMhTAF6TyFDzC7
	 GyDQQEnWyFqwu0yVnyg69ZPtY6xUZhgwt5mozMHklS85aHxBu+hsCaRI51jLiZ8c4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Qb+M1XRJPl1KHlbqTq6A/IT+xzHxvvYSmudDjLuMfMI=;
	b=kbmHtCit+ZrlmtOzwpwdMhU9WRGNW2tSlkZjTeLTkmFnkIMP73spZP1NKcE6ir04VELS
	 zwvThqGltfyurtfI2WoyY6prrADJhvwMGY6jolkHvk23fyv0iRQ/Gnpmi7052krokFdda
	 XglNjZCIjd2d0xnObAfmZR/SvRaJkBoR9iDnW3FXYiv6EXUv38QSNh9ruJgBjUdVaqliO
	 Gq/iO+TVgTzo3wUA8Ho2PD+i3GMP0g54cn4rB+7lMxL3BKiYJeuC4IIr5Hq2XspMyy5mG
	 cG3/mQXuB4CVMyIN8Ym7xhY0ePJqicNFOwK+z7tTvL1pP786lR8aVSNk7fyjVan1hCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRgXQjo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9892E606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 23:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRgXQjo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279FC1F0093B;
	Mon,  7 Dec 2026 23:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684838;
	bh=Qb+M1XRJPl1KHlbqTq6A/IT+xzHxvvYSmudDjLuMfMI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fRgXQjo3bhvpEHIm9iPu10JSXOdfkh/tCxZfN82RNwi9KmU6vl0e5iQZfyhI35WWL
	 +9rRWm0tzuSlO8gH3sgxRQPA/JfLHLh4sO11MXlFK4bgvrRbbz+ye/YVNoBkIGCOx8
	 8vmkY1yFylvBL3jVGBhKYMN6T5OupBis4R7gdPtQDYfv7++SZRZ3WsYbaN3bfahV1+
	 YDfroAzrIcJMh8cWc+nj/IltGtPC3sRvI5Snqgkoh4vYnxerBgpwqj103hwmNMucl1
	 i604HchOhcxMUIquux2vbJdtmpiuu9+W7gvRg2BDKRF+WuEMayCtpNVdJexUSxuEjv
	 sThrgj0yDqN7A==
Message-ID: <sashiko-outbox-255357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207225036.17062-4-acme@kernel.org>
References: <20261207225036.17062-1-acme@kernel.org>
 <20261207225036.17062-4-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:07:17 +0000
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
- [Medium] perf annotate: dtype_cache lookup runs after DWARF reload and
  linear scan
--

commit ba30db5cdc5a779e5b940b7b7c4e6c2f81b2750f
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Cache the per-instruction data type resolution

This commit adds a per-(dso, ip) hashmap cache in tools/perf/util/annotate.c
to memoize per-instruction data type resolution and replay the associated
stat deltas on cache hits.

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 58f5d23d08f80..9798de006109b 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -2875,28 +3087,41 @@ __hist_entry__get_data_type(struct hist_entry *he=
, struct map_symbol *ms,
>  		return NULL;
>  	}
> =20
> +	dc =3D dtype_cache__find(map__dso(ms->map), ms->sym->start + dl->al.off=
set);
> +	if (dc)
> +		return dtype_cache__replay(dc, he, type_offset);

[Severity: Medium]
Should dtype_cache__find() also be checked in hist_entry__get_data_type()
before reloading DWARF debuginfo and scanning the disassembly?

Each cache hit from hist_entry__get_data_type() currently runs
dso__debuginfo() on DSO switches, calls symbol__annotate(), and does a
linear find_disasm_line() scan over notes->src->source, even though
dtype_cache__replay() uses none of di_cache.dbg, arch, or dl.

With an outer sort key such as perf report --sort cpu,type, sorting cycles
across binaries, libraries, vmlinux, and modules per CPU, repeatedly
tearing down and reopening DWARF files via debuginfo__init_offline_dwarf()
and linearly scanning disassembly for already-cached instructions.

Looking up dtype_cache__find(map__dso(ms->map), ip) before the di_cache
reload and replaying immediately when dc && dc->replay !=3D DTYPE_REPLAY_NO=
MEM
would skip that work on non-fused hits while still falling through for fused
instructions and separate lock-prefix lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207225036.1706=
2-1-acme@kernel.org?part=3D3
