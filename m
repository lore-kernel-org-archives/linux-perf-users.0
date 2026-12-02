Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238006;
	b=L9zRsb6as+gymcoQ8zTmFkfjkD0eBmRdjSmw5kWMUDAt/kcJAIAQvUynCHm8hXjfRYIf
	 11p/o23Sy0NEZqD+VxdBC4aJbFx+unYoH7fugUFkagf4mOyfdyztXoi7tg3qEJWS2Zuky
	 YXi8i6+MUox9+1jFP3LK5eNKAuQlsiE8fZhpYz1o96uv7ea/BDg0vA6ow07plFE7BVSSG
	 7sZS0ifEfBJzBOKkzGIqB418lmKf2Pltua/A1+V7EXhnD1u/5HG8Vj7CoLZHJxu9wSfGU
	 GnY4WFBH7Iwub6/c6gKuOgQQhbXWfqC8njeprPzm+gdeYCBGBnGtWRZOIsUcguNez4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EYCtCmXGh18Qw0zvToASXVAftS3BbM0stj+ScFVMW6Y=;
	b=G8e8IesG90EVrLv6iD+BFVeyZEGot5dlaV6RLOdDIeY6lERRnyvZ1jsg3JvnpRa+ZVmn
	 Mu0CunepAGZKBW6vDFOSMXvuz90WVttHzZM2nCyiHcN5hP61hqYhZC8kQbJ15I3pN1XEa
	 SDuh+do3RpTbeyHRG1Qx2aAb40ildYizrwLa4ET2SX3Ak4+OBBZxYYUxmF/VWpBGTEKHE
	 gthNA6AFMW0EJcgXzFFxYGqvEDu1cXI2KWxwCAeYTu9elfqEEP8a5UMyGOnx4sQ1gYT0n
	 McH22mN74iGoUx1hu3wa+1GN5PohODXbHPC3YcmvJAUAW97iA8wdYIJWypfypuZkF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmuttvn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54144606A333
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 19:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmuttvn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE3B1F00896;
	Wed,  2 Dec 2026 19:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238006;
	bh=EYCtCmXGh18Qw0zvToASXVAftS3BbM0stj+ScFVMW6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zmuttvn6dPy04ppULHqZ5KIUEhZ5qjVuJb2VvXlSxahq/vgFtA5Gjnhu41jToqcd/
	 Oa8iKYNou57K6tnoKTROYzICAVHd4Pv1UhdwcDXpfep2w85nfGDJWBnbe7UG3z978b
	 YTAfCnsrjHPil9Ied75cyz2JXPXSM9OGkn8KR8rPSKLwMG2hmx8ZKlbG0fEj+uOdhJ
	 fAxOfFmRxADAsiANixqu+g2X422xso9Hl7XFEFu39YF6AZPnjPAv0usEpIiOJvnzUj
	 glN0YWv8M84hwug9m5ARMWszpMtZNtWfNg5ddqhaFopXWDje8qY0/X44MubtaL7/z/
	 ucgGuriBcEFMQ==
Message-ID: <sashiko-outbox-246505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] perf build: Mention NO_* and BUILD_BPF_SKEL=0 flags
 in build messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202185614.3421941-1-irogers@google.com>
References: <20261202185614.3421941-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:00:05 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> A few errors in Makefile.config (libelf, libtraceevent, jevents, and old
> Python) already mention the corresponding NO_*=3D1 flag, but most optional
> dependency warnings and several errors only suggest installing the
> missing package. Mentioning the disable flag directly in each message
> avoids having to grep the Makefiles when building without those
> dependencies.
>=20
> Update Makefile.config and Makefile.perf to mention the corresponding
> flag in optional dependency warnings and errors:
> - NO_BABELTRACE2=3D1, NO_LIBTRACEEVENT=3D1, NO_LIBBPF=3D1, and NO_RUST=3D=
1 in
>   the remaining optional $(error ...) messages.
> - NO_LIBDW=3D1, NO_LIBDEBUGINFOD=3D1, NO_LIBBPF=3D1, NO_SDT=3D1,
>   BUILD_BPF_SKEL=3D0, NO_SLANG=3D1, NO_PYTHON_MODULE=3D1, NO_LIBLLVM=3D1,
>   NO_LZMA=3D1, NO_LIBZSTD=3D1, NO_LIBNUMA=3D1, NO_BABELTRACE2=3D1,
>   NO_CAPSTONE=3D1, NO_JVMTI=3D1, NO_LIBPFM4=3D1, NO_RUST=3D1, and NO_PYLI=
NT=3D1
>   in the corresponding $(warning ...) messages.
>=20
> Also document NO_JEVENTS=3D1, NO_LIBLLVM, and NO_RUST in the top-of-file
> option comments of Makefile.perf, and fix the LIBUNWIND comment which
> still described it as opt-out after commit 13e17c9ff491 ("perf build:
> Make libunwind opt-in rather than opt-out").
>=20
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Link: https://lore.kernel.org/all/20261202141307.GL2883950@noisy.programm=
ing.kicks-ass.net/
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202185614.3421=
941-1-irogers@google.com?part=3D1
