Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109718;
	b=EUT5DXHeT9E1oa5G2sdJHyBTNQVXYk0PQOcVvpchwvGBTe/aFF483egB6dlhCeQNEU33
	 fF7BQYk8cudZBT0W+sSyDip2wTGsFI0ksD2mHurRE8/zNhwCwvrInFm96bctD9crlSLbp
	 DsGH4L0LWyt1eE27wVypbA5/xABP39kQd14jaE67OsYlr7hNkE8IfdEfSaFpxIlyQPQG6
	 eq3rd2lJU67obQclDAQK/xK7H12vROJ+Se05a8EeHlJ8dSoJOqkafffudg8tVuGxEFcDR
	 qRmrCXAdCqlaFI5ao1UpyNvjNmnidjbJO879PY6MB44BQRwj88fXbzQGJlHJoPifDkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sW3NzugskLIo2GBjk1lSDbNmDWKtpBjX2peCejrjWTo=;
	b=1lOu0POndBWOJGVb/AK7U1rAlRIKIZOXUZ+gSBFVvL0woE1dNKtnzwK63Y7HZXYiFbsL
	 HeUD3r8B80DiGAZbGhJSQ1OKIEx5EU9SeKVHLL0J5c53SnUSVNph+CMFpaRx/ui1NMJd8
	 b+CJ24vAUDwmYJoX9DcIO+EKE9tUpF3Pwtr9ZT98rEfP083x+aE3ckB8nMGscMOSMonqn
	 V04sNiP9xbJt/D7rVxKwg10Kg2vnFgyjb7MR1Mw9AlLOr/mgo6hvXE2cTofxcWCeb5Cvg
	 ejH+Mkjk5WLE5WOEF2vzhSc+iys6vUCds+Jgjx/DHobnQA5kENrILpq2gnKE/j9aLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CSjR+zG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6406606A336
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 07:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSjR+zG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7006B1F00897;
	Tue,  1 Dec 2026 07:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796109717;
	bh=sW3NzugskLIo2GBjk1lSDbNmDWKtpBjX2peCejrjWTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSjR+zG/a5GQSc77gBAbKgCVJYw62EKdC9nQeq7WH6r4F59CuC3ZKgxRE9G1bRUwk
	 vzl1zoQdWH2DfBUr0YZ+NvlVhgL8vRO5F1u2zkPxjjZVthc3CoAWmKXbjqJe8ljwua
	 662rBeNQLS9pB4UMs1KWTAJ7mANcPluQgWerBcQkhiBkgUMScJaMajI633lh6q6toi
	 0KgTCjW/IaikjSgRpacS+f7rh2CVDh0ajUUIQthU6ku6i4MyxZn+1CBcwqgoQE+qav
	 bSDhR29ZmrG+T8Tbqyam6VrDUoP9TTLEi7I2QuVf9+84kuiycW+wBnI4LH1HBHXDU6
	 OFGjN6pXGrYpg==
Message-ID: <sashiko-outbox-242760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] perf evsel: Add missing bounds checks in
 __evsel__parse_sample()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201071435.824674-1-irogers@google.com>
References: <20261201071435.824674-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:21:56 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> perf_event__check_size() only validates event->header.size against
> evsel->sample_size, which covers the fixed-size PERF_SAMPLE_MASK fields
> up to PERF_SAMPLE_PERIOD (plus PERF_SAMPLE_IDENTIFIER). Every optional
> field parsed after that point in __evsel__parse_sample() must validate
> remaining payload bounds before dereferencing array.
>=20
> The PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_CGROUP,
> PERF_SAMPLE_DATA_PAGE_SIZE, and PERF_SAMPLE_CODE_PAGE_SIZE branches
> dereference *array without calling OVERFLOW_CHECK_u64(array), allowing
> a truncated or malformed PERF_RECORD_SAMPLE event to read past the end
> of the event buffer.
>=20
> Add the missing OVERFLOW_CHECK_u64(array) checks to all four fields and
> add truncated-sample regression tests for them in sample-parsing.c.
>=20
> Fixes: 3b0a5daa0610 ("perf tools: Support new sample type for physical ad=
dress")
> Fixes: ba78c1c5461c ("perf tools: Basic support for CGROUP event")
> Fixes: 542b88fd1276 ("perf record: Support new sample type for data page =
size")
> Fixes: c1de7f3d84ca ("perf record: Add support for PERF_SAMPLE_CODE_PAGE_=
SIZE")
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201071435.8246=
74-1-irogers@google.com?part=3D1
