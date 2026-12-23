Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062554;
	b=GKlevk/oClGqcaTIvSF3b2LbbmJPDrtHNcorZ9VzD8fouCwaINY3pKlyCadFC7+9Yq2/
	 OUMj1lSLbIWFN9wfslxcIKhcudOCDqPaaUHQ/XN19p4eLiKM0IQaQ9Ry0DVtTlRvHbxX3
	 EdMpgtRaWPhgwhDWvQ3oFRorO4NuKNfCM8ZRcoZ1Gn6mmqPg4CyVy2OhUeLaWOAA1hMBZ
	 t5SO5wZrNIpWlf8OFnkk9Twy8Ad21emKz5mZZWxvUiYpp8VVq2NYYvqpzbmt3DGWHStpV
	 umd3jl3n7bAfCgGLPABrAcNHf3dDPltx8+JsIqYH8uuFsYW4lqZ4rSIA0UY3pOdv8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ys4jLCXodVOqxFdhmakjvk7uFyVi1/NJIS27QTmYv+A=;
	b=UbW8VuRPahVK4wqmHgfTQPeGY50NGzZRrQcjQnfR7bfCb3KohlhAWrKMAabScH0mpOtp
	 m1P+ULoxdov3P4HwFyeOlaVb/J2SgS46DYKhZeYMcg6esoEUNXtbAm31I1ZqIt3EZofPH
	 Tdhq2h6TrfX7raeyxHo5eftf/drBd0KR9zWc6LzZwCNJ6NYdyd4/OZycQG2UE47+77Bii
	 HjzB/M01DSww6qm3urJe0VIBTxBjYcOR1n7KCOh6+n/4zXbG1KTxyQOLa00S/7E7gKKte
	 KwOLm/MLFSzPB7//LXfMLNs6zI6traVIy1i6j893L6wxNELdu7e5+MiCMJKH3y6j+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSmKX9KW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886B7606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 21:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSmKX9KW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C591F000D9;
	Wed, 23 Dec 2026 21:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798062554;
	bh=Ys4jLCXodVOqxFdhmakjvk7uFyVi1/NJIS27QTmYv+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hSmKX9KWaxn6xrOK6YWE9bwDFA1+ki6aTBj7ijB7DgzeiAh/Bn8UWCAk0RgTG6/dX
	 /x8gJKaS7GQXdO2Cm35RoxZgsh+0iT/LbtQ3FT+YSoavTB72ZzngePLwBSNnYr6/mQ
	 YSP0Tm8OgDuS6Vo5vL7xMd3QMCgcNYUI10DMuQjIPM5pGxPgZLkXwTWzJngfQFE+ew
	 WsfbIK3iTxCbpKiu6QqKxw9hwNgdcFogskDmqEAmpOgEdKwikG5PSMb5mU0KfrfaQ9
	 ZytfB1+qMbeOkDvSNI2z6upBHG7YI6kuvU/PJuJOG4MRgkRgcYfuSPTjVQmhhO/y3d
	 SI3t1ctKdaawg==
Message-ID: <sashiko-outbox-286601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-v7.5] perf build: Ignore legacy pmu-events JSONs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223214500.2729079-1-namhyung@kernel.org>
References: <20261223214500.2729079-1-namhyung@kernel.org>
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
Date: Wed, 23 Dec 2026 21:49:13 +0000

> A recent commit moved generated JSON files from pmu-events/arch/ to
> pmu-events/gen/.  And it removed the .gitignore entries for those files
> and dropped the in-tree deletion from 'make clean'.
>=20
> But developers who previously built perf in-tree on older revisions
> still have those stale generated files, so git status reports a large
> list of untracked JSON files as Linus reported:
>=20
>   tools/perf/pmu-events/arch/common/common/legacy-cache.json
>   tools/perf/pmu-events/arch/x86/alderlake/extra-metricgroups.json
>   tools/perf/pmu-events/arch/x86/alderlake/extra-metrics.json
>   tools/perf/pmu-events/arch/x86/alderlaken/extra-metricgroups.json
>   tools/perf/pmu-events/arch/x86/alderlaken/extra-metrics.json
>   ...
>=20
> Restore those three entries in tools/perf/.gitignore with a brief
> comment noting they cover leftovers from older in-tree builds.
>=20
> Also remove them in 'make clean' only when OUTPUT is unset or points
> to the source tree.  Handle (originally missed) legacy-cache.json
> together.
>=20
> Fixes: 112d990b7c28 ("perf build: Avoid copying pmu-events JSON files int=
o OUTPUT")
> Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
> Closes: https://lore.kernel.org/r/CAHk-=3DwiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+=
ca-E73g00nhh=3DQ@mail.gmail.com
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223214500.2729=
079-1-namhyung@kernel.org?part=3D1
