Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234782;
	b=Jgi5x0zd15BSCJavwscWRz1R+TVJP252jSeVc3TS8Zxcc7SyFsK7Qr2mFaaWjlpzdbN1
	 t0YrEnZ/TQhDNLMe2/mEnhIPxL2nb1/JEkVbmYpU7Q+YJJu0xH5nR7HMqderfDKlSCGDs
	 P/94qSv8m0wG0KewkZJ3ctZPCJxvzUg5SLFhrKh+qTXDonQexcYyPW6rY623etYqllEJc
	 oCQSxPLkMlFCVXI8Amlw3ZkZN4rmg/aYDlzgGgMi1qU5qRrYsFnBDcXLS2WujTEDtDlgv
	 rvMVTvQEEERFhntv+hrCG5Zyi3QDrZ4FvXEL0evH0OBVhhEMveYgcGtAab1+3KN79Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pQTTIW3RWccFYTnboRugIRaOIQC4Yq+Fl0anopWeH4o=;
	b=gVJjr8Ni3OaSc1BsKoLWZjO4CttF9eKxEmiAo3KSOZrux9k1Hz0HV3Dx+cqYYozqEkLz
	 xkRun/IBDcH00VJwEMojoN6QXlAgFK16Rvf9VBTNJWz2AgmzNPL5VGECF8MqmM6Bgjd9v
	 c96cMviDwZIbkM7/4fEr4JwXAtoe40qzzJFetTmMn4FTju7wvMH+c+PSVJZWXM4YqIN7Q
	 Eohk02mE3ERQauH6QOW2SfXhnRSmqLMYhk7mPmbsWdY3YHdoNNOdeb1gJheK9aE1Ui/UH
	 7WveOBV8Cq0icr/CPbEabUNAVF8r/XXdgVZF5t3IiiFpFmiSkD0nN7I2DM8d8f7HDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqSsMlpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B561606A338
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqSsMlpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC741F00893;
	Wed,  2 Dec 2026 18:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234782;
	bh=pQTTIW3RWccFYTnboRugIRaOIQC4Yq+Fl0anopWeH4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqSsMlpvP6he4RU8icd9Oy6fEq7rJNfp5D0d2uWkwvD3Gdnrm49FfCgG0+xkBkpsJ
	 vEe2d5uXtfuXMO4nWIr3dNZcdQE8r+vP5SPmMncrVJlIRM0GhknX4HSzG8bR4Q+ISX
	 BuSl+ZmIT25Gc8Abf5WEw7MUZG+j9+v5f2Sd9+X/NqRgYTqnkJya74S/HyA5ZeMjbX
	 O08X/Np0BTpfpUQj3COeOvpj8BjtVWXj6WxC9p1e83JdIU4kYSiJQVymSLpHaO4ihE
	 wmhKuM+XE22/f3XJSOq2bUx2llv7syM1GqslzMShUloTMBG69krxdlHTmieR2MaIPg
	 xHO61R8LrAK2Q==
Message-ID: <sashiko-outbox-246403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf/core: Fix ITRACE start suppression for
 inherited events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202-perf_core_itrace_start_fix_inherit_event-v3-1-72e96d7e1f30@arm.com>
References: <20261202-perf_core_itrace_start_fix_inherit_event-v3-1-72e96d7e1f30@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:06:21 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> ITRACE_START supplies the initial PID/TID for AUX trace decoding. For
> inherited events, perf_log_itrace_start() checks the parent, but
> perf_event_itrace_started() marks the child. If a child starts first,
> the parent's flag stays clear and subsequent schedule-ins can emit
> redundant records.
>=20
> One option is to set PERF_ATTACH_ITRACE in the parent's attach_state.
> The child holds its own context lock during schedule-in, so this update
> could race with parent teardown and overwrite changes to other flags.
> Taking the parent's lock as well would require nesting the two context
> locks in a consistent order.
>=20
> Use a separate bool on the event to record whether the PMU has reported
> a trace start for it or any of its children. This lets subsequent
> schedule-ins suppress ITRACE_START independently of event attachment.
>=20
> On the tested x86-64 and arm64 builds, the bool fits in existing
> padding, preserving sizeof(struct perf_event) and the offsets of all
> existing members.
>=20
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-perf-users/20260901164705.042781F00=
0E9@smtp.kernel.org/
> Fixes: 9a6694cfa239 ("perf/x86/intel/pt: Do not force sync packets on eve=
ry schedule-in")
> Signed-off-by: Leo Yan <leo.yan@arm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-perf_core_=
itrace_start_fix_inherit_event-v3-1-72e96d7e1f30@arm.com?part=3D1
