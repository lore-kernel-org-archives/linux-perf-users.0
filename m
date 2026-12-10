Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890206;
	b=BV0G3NZz39NZfERr5Lx+kLR+2XskzlKw77bvnvHb4GbKaG9SyZ07fwh5uw84E+7ziCbe
	 HQPBaPm1/7nHyvWlqFxc7j0xZQcr+9+btoCz5G8XtP13DAZgGqYwX/xyCYq47ppPpaQbj
	 GH6W/VHQopm5m2L3gbk7UMCSVdErJnAfksWu6HS/NGWgkD92I3LdgSXmByIWhYcNSiRP6
	 E6dtEGn8CRvLKD53qvwyuo6QLPNGBHaDtxvEqNIQahMM1/WbygScpJSJ/9f+4ZAhSxaLZ
	 vMa/ACp3J5n2Wm510LfdKOVwbEWTog1tKyYNxtQghgzsGd/POopWty9ccVsWFUacNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mU7VHSBOF3Xs4EeZgVLkK8T3PDlSgpDtsoHAeFleg4g=;
	b=WYS4sbAZMSHiQ/ETJ2ET1NzZu4rrYCFhepk1U6O5/b6Yrvy0u1IK5ZGMeHc+ThX0+LfN
	 ek8kZ4x7Clgi97d8BGIktl7mhpLRPOpr/gRkWGfpKqh+oaOXKYRx7SDtsAkCxJV/+XctZ
	 RSrKR+vOCOgbiCpLtTEmefWZH/xQ1IeIZ0F3CRKtOU/ei6kkfRS+w5/0Swj/FwtJkKP0a
	 LgHArkZ6Jf4qmJyYve+nAznJQgGfkDEZcU0EX5IlfaXNsKz/KYXqKCX221qdxIf7RJ0Kp
	 TNRkS0s07L3AVkZjYht14aWesT+nJBxETwuv4LezORv/sLawYknfVoznyo8tgkc6I8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR9GSW5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A01606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR9GSW5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81E71F00936;
	Thu, 10 Dec 2026 08:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890206;
	bh=mU7VHSBOF3Xs4EeZgVLkK8T3PDlSgpDtsoHAeFleg4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZR9GSW5O+1ekyXsfu7UYJ93hx0odbSo9L7CeG7X0+6fkTnrIiZzbiqB9Q3i4JHllV
	 4NohUprARNTxpLucoPt99+O+5jSEkbpk8rfXKSvkuP9z0HcqeCo0CvgEVG8NiktVI0
	 /RCiqHU2llxwp2Iv6PkakyJeWsjJtg3aKZ1RKUaD+ZjaFfuC3O+KVm3aPTRAI7z5Xk
	 ASZfca+kBePpAfFZIrSGmZcmWnicZr/4j5JVsWJhm0t+vdwLBp1xZI6HU9/zs14Lka
	 ywkmXfTv64UnZjoJS8nmDmoA5prrdL8mx4GGZIX9UvJRfcN76Uemjfo1rXoHJWOJ9q
	 Q4rSulJlFCdhA==
Message-ID: <sashiko-outbox-260485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/26] perf dso: Add lockless fast path in
 dso__find_binary_type()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-2-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-2-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:10:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf dso: deferred binary_type write breaks BUILD_ID_CACHE
  kernel lookup
- [Medium] perf dso: lockless binary_type read races with post-search
  dso__load() writes
- [Low] perf dso: EMFILE fallback in __dso__find_binary_type() clobbers
  binary_type
--

commit a1398cc5eac5e3706014b5ab69333a3ac4859635
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Add lockless fast path in dso__find_binary_type()

This commit moves binary_type and bintype_searched out of the bitfield block
in struct dso, defers setting them until the binary type search completes,
and adds a lockless fast path in dso__find_binary_type() using
acquire/release ordering on bintype_searched.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 5a549c7feca6b..3785d7e75c80e 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -906,10 +907,9 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
> =20
>  	do {
>  		struct nscookie nsc;
> -		enum dso_binary_type type =3D binary_type_data[i++];
>  		bool nsenter =3D false;
> =20
> -		dso__set_binary_type(dso, type);
> +		type =3D binary_type_data[i++];
> =20
>  		errno =3D 0;
>  		path =3D __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);

[Severity: Medium]
Does deferring dso__set_binary_type() break DSO_BINARY_TYPE__BUILD_ID_CACHE
lookup for unloaded kernel DSOs?

On the BUILD_ID_CACHE iteration, __dso__get_filename() ->
dso__read_binary_type_filename() -> dso__build_id_filename() calls
dso__is_kallsyms(dso) to choose between "kallsyms" and "elf" in the
build-id cache.  Previously dso->binary_type was already set to
DSO_BINARY_TYPE__BUILD_ID_CACHE, so dso__is_kallsyms() returned false and
resolved .../elf.  With dso->binary_type left as DSO_BINARY_TYPE__NOT_FOUND,
dso__is_kallsyms() falls through to matching [kernel.kallsyms] and resolves
.../kallsyms instead.

Because kallsyms is plain text without a .text section,
filename__has_section() fails and dso__find_binary_type_locked() caches
DSO_BINARY_TYPE__NOT_FOUND with bintype_searched set.  Callers that read
kernel object code before map__load(), such as dlfilter__object_code() ->
code_read() -> dso__data_read_offset(), then fail to open the cached
vmlinux.

[ ... ]

> @@ -964,7 +965,8 @@ static int __dso__find_binary_type(struct dso *dso)
> =20
>  	if (ret =3D=3D -1) {
>  		mutex_lock(dso__lock(dso));
> -		ret =3D dso__binary_type(dso);
> +		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
> +		ret =3D DSO_BINARY_TYPE__NOT_FOUND;
>  		dso__set_bintype_searched(dso);
>  		mutex_unlock(dso__lock(dso));
>  	}

[Severity: Low]
Can this EMFILE fallback clobber a valid binary_type installed while
dso__lock(dso) was dropped?

CPU0                                  CPU1
__dso__find_binary_type()
  mutex_lock(dso__lock(dso))
  dso__find_binary_type_locked() -> -1 (EMFILE)
  mutex_unlock(dso__lock(dso))
                                      dso__load()
                                        mutex_lock(dso__lock(dso))
                                        dso__set_binary_type(dso, JAVA_JIT)
                                        mutex_unlock(dso__lock(dso))
  mutex_lock(dso__lock(dso))
  dso__set_binary_type(dso, NOT_FOUND)  <-- clobbers JAVA_JIT
  dso__set_bintype_searched(dso)
  mutex_unlock(dso__lock(dso))

Because dso__load() takes only dso__lock(dso) and not dso__data_open_lock,
it can run in the unlocked window before the fallback path and set
binary_type (such as DSO_BINARY_TYPE__JAVA_JIT or VMLINUX).  Previously,
the fallback only read dso__binary_type(dso) after relocking, preserving
the concurrent update; now it permanently latches NOT_FOUND and breaks
subsequent disassembly and data access for that DSO.

[ ... ]

> @@ -977,6 +979,9 @@ enum dso_binary_type dso__find_binary_type(struct dso=
 *dso)
>  {
>  	int ret;
> =20
> +	if (dso__bintype_searched(dso))
> +		return dso__binary_type(dso);
> +
>  	mutex_lock(&dso__data_open_lock);
>  	ret =3D __dso__find_binary_type(dso);
>  	mutex_unlock(&dso__data_open_lock);

[Severity: Medium]
Can this lockless read of dso->binary_type race with later writes from
dso__load()?

CPU0                                  CPU1
perf top: thread__e_machine()
  dso__find_binary_type()
    ... sets bintype_searched =3D true
                                      dso__load()
                                        mutex_lock(dso__lock(dso))
                                        dso__load_vmlinux()
                                          dso__set_binary_type(dso, VMLINUX)
dso__find_binary_type()
  if (dso__bintype_searched(dso))
    return dso__binary_type(dso);       <-- data race / transient VMLINUX
                                          dso__load_sym() fails
                                        ... fallback to KCORE/KALLSYMS
                                        mutex_unlock(dso__lock(dso))

Acquire/release ordering on bintype_searched only avoids a data race if
dso->binary_type is immutable once bintype_searched is set.  Because
dso__load() still updates binary_type with plain stores under
dso__lock(dso) (including in dso__load_vmlinux(), dso__load_kcore(), and
for DSO_BINARY_TYPE__JAVA_JIT), a concurrent lockless reader causes a data
race and can observe intermediate values before loading finishes or falls
back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D1
