Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890683;
	b=BgjJzb/1LZD/LKl6wmgiWi0hDNGxF9P1DKvrEpeCMvQi8uIX9ypcom9j2w8vORGM/m1z
	 arjplFJc8DPODR+0S6pNnrggsUPiHtcfIAHLpqpQXVFDrz/t0jK4hGA94d80AppBKXBD2
	 EJ799xLHYbp4GI8ZO/IKss3t4gi/47+QK6DkbK1+V+9qSozTHwbcdYoq8SfMCyHxUXEJV
	 nYPtepQYlmjRxXtXBuDM0jLDylHpbdo7tK5GqJgUR/zncjXUhO7bRJIlZt0JcWgPSrMye
	 ZIQRMZHbhJVi0LEdPwe9S28EaoCGR8CTMfNl+WVZ6kdP3tLLTCjewyB2/BsvMZoxWPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/eT7r0vvtslkTRhQUQxf/n24I5jXiS/QXXRyJyknD2U=;
	b=S1eWAK1MnoTTC6UqrxIjIq03GcLShBr0eudGR1b2xH/aKjW4S1n7py4E0+vxaFfpRygv
	 8XSXGh5UV/UyaDYlx8on76h1IaiQptX29/O/LrbyhP37/TdHZcbsZXkNBQBUzSHqiwr7D
	 xj7jHZSv2fifJ0Y077xsvzlQXZgtwKF1QMs4/G7WWNMJDUkLfm2+Ez4KG6okhst44v/wC
	 3ayHHyd4GB7hEIfz11drVUcgCJ14mhM8/Q3xrMOb8qEgobKOATHiOeKPVxV9TbBHANYxK
	 fVVI+ZeJpg0kuvTvHVC6XvdupKhbJUMPJOv4Icx58NnLHYqyTDcOAXLmRyYChqfPwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POX5gzns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877DE606A323
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POX5gzns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6CD1F0092B;
	Thu, 10 Dec 2026 08:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890683;
	bh=/eT7r0vvtslkTRhQUQxf/n24I5jXiS/QXXRyJyknD2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POX5gznsha0vdlc6mLopatljDk4HtibOjxr7OBSpP1MrrZTDQ7yrxVNOzwPPWq5Wn
	 D+H2zyt7p+w6VFwl6l5vnq+UMlSx1WTQqerx5Dcdyed0DKGSsvYpSUFCrk8jfY7stA
	 nDdlA8HqpzXLTu50nzM2/Gh7utItCJhBp+t7ge1kJv4vx1Zn53CTI77RxZZX9qCFkM
	 OZC/8VBRr2gfr4+BQhemP01F6aoIWJmg8QFX26X3/YHL6G+N+vjEyENibLlfQGYzL4
	 FT7ZQ6Qgx+KiVm1JnMv6aEndF4q4g628/jM2e9OBZipCLFOArGNqUlRkj6i3srTRnW
	 zobLfReSt3dqg==
Message-ID: <sashiko-outbox-260509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/26] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-25-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-25-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:18:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf symbols: dso__load_symbol_names() may open host symtab
  in wrong mountns
--

commit 5934d5fe7898bfd4080740423803740ce2c07f8f
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit switches dso__load_symbol_names() from opening and reading
the symbol table file directly with pread() to using the locked DSO data
cache helpers dso__data_size_locked() and dso__data_read_offset_locked().

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index e623fb04cfbac..21eaffc5522f7 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c

[ ... ]

> @@ -1700,17 +1721,11 @@ void dso__load_symbol_names(struct dso *dso, stru=
ct symbol **syms, size_t nr)
>  	if (i =3D=3D nr)
>  		return;
> =20
> -	filename =3D dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
> -	if (filename)
> -		fd =3D open(filename, O_RDONLY | O_CLOEXEC);
> -	if (fd >=3D 0) {
> -		read_symbol_names(dso, fd, syms, nr);
> -		close(fd);
> -	} else {
> +	type =3D dso__symtab_type(dso);
> +	if (dso__data_size_locked(dso, /*machine=3D*/NULL, type) < 0)
>  		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso=
));
> -	}
> -	if (filename)
> -		dso__put_filename(dso, filename, decomp);
> +	else
> +		read_symbol_names(dso, type, /*fd=3D*/-1, syms, nr, read_name_bytes_ca=
che);

[Severity: Medium]
As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
now open the symbol table in the wrong mount namespace?

With the DSO data cache, dso__prepare_open_locked() calls
nsinfo__mountns_enter() on the current dso__nsinfo(dso) whenever
dso_binary_type__needs_ns(type) is true, which covers SYSTEM_PATH_DSO
and host separate debuginfo types.

If a host DSO is loaded lazily while nsinfo__need_setns() is false and a
container process later maps the same binary, machine__findnew_dso_id()
can match the existing struct dso by build-ID and map__new() overwrites
dso->nsinfo with the container's nsinfo.

A subsequent lazy lookup then enters the container's mount namespace,
where missing host debuginfo causes set_open_status() to permanently set
DSO_DATA_STATUS_ERROR (turning remaining symbols into "[unknown]") or a
stripped container copy with the same build-ID is read at host offsets.

[1] https://lore.kernel.org/r/CA+w=3DM=3DQWccO=3DP+rEXukugtpz3UmJvSDa3hOtNY=
WjZ4nvJc=3DxtQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D24
