Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315678;
	b=BfdffBAVZ6fYn4Sj63yKRJRdzQA/fHnBR4bOD6i4mQLmdSXJ8T8W/TlOFRlWDwZJerAL
	 LMQU7kqsPNCCACNGyvQfzt+HeaC6+8Xkx8qBDiJjCyaq+uvUEsKOb+617dHynIt3e/IHt
	 166UH7H6/OsQLw8zTSgIVtk8JY002H+IbYXoQ3qKAtX6WH7eyQctaRBRVDfEA7S5kVrYr
	 2UetwDT3ZfydmHKx2KOavGWUnBG1fS8k+wSzBf/1Jsl8YeSXDOZRtjlSHx8lVlmlbxj0l
	 BCxDoxOMQCirQldP8HEsR7LQaaamCjy5X1aQhJik9vgulHMfocvWehU7tIlBvBpexYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UhymfCsjn8D0VEejvy0z3URJAOJ9kS0qkJ9TzrOhV2U=;
	b=TSwzHVZFqoMa8wyoLnz0ap5E73zKWzZfctGDozJNF8qZhlcRgLMmd3qRpesbR2vaPtyi
	 cU43qcJ/CjFoR0O0mCt5HHtI3jwtIpe5AILUxSv9C9YvQwRykxmgLwEqLgvqjzClb8pDT
	 DmCUyq3BoDPyAo61zhz2zPvTbKvIpBYPy9GBt+RhLI+8imzuaXzlJLf+/kcssdi6Mn4DW
	 A75Aiyoh/ZjEKitsdMt9Vsl/OaK3+ubdbAcREs6hqu5NKAXywTMJ2fq9ooBKVfLsHiV6A
	 e/hCo+bjpBs8fy8s4mNwaXQO1hNNhdEB8O1AewZ5ffsOeoE6A+C4B7Y/T+K6weCJ2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njlnPtIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9C8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njlnPtIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0944D1F01564;
	Tue, 15 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315678;
	bh=UhymfCsjn8D0VEejvy0z3URJAOJ9kS0qkJ9TzrOhV2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=njlnPtIRJj+Xyb5Lq6TIYL8OFGBtmCF5O7Y+pg1Q+PIftWDCGlLnK1DuN/65i1Hqd
	 UiwEtbWNB3GM17qbuy/4mNnKmucq/Kknz0JCuSyEEIB8fOy60asK3E9AjsmCGr4YGE
	 650aAbMf1msmWZqrxUXwSt4aO38PcVVgXySSNegbACa3u3b5moWf7xvuvskjQBlBGQ
	 hI3D8pfuhm6CcjRXD1myPiUNF60jxbb8FsT2ELCGzLEznGNBVvcK3T+LBYW8aByNNP
	 sgdPp5hbkIbW3vX391iGTHIAsdEt7UHJhpzqbMma/5P8IzHYtcLqqk4AfFoTPtDtVD
	 AZmlawc7e3FFw==
Message-ID: <sashiko-outbox-270046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] perf vendor events intel: Update arrowlake events
 from 1.21 to 1.23
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <42624ed5825daf9419dd22045c7192a68b05d120.1797314884.git.irogers@google.com>
References: <cover.1797314884.git.irogers@google.com>
 <42624ed5825daf9419dd22045c7192a68b05d120.1797314884.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 06:21:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: arrowlake commit message contradicts diff on added PMU
  events
--

commit 9ae1e4c0f552118925f46472ae04cd467be972fa
Author: Ian Rogers <irogers@google.com>

perf vendor events intel: Update arrowlake events from 1.21 to 1.23

This commit updates the Intel Arrowlake perf vendor event JSON definitions
and mapfile.csv from version 1.21 to 1.23.

> - Add cpu_atom/cpu_lowpower MEM_BOUND_STALLS_IFETCH.* and
>   MEM_BOUND_STALLS_LOAD.LLC_MISS_OTHERMOD events, cpu_core
>   MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2} and VEC_DISPATCHED.V0..V3
>   events, and cpu_atom BR_INST_RETIRED.{FAR_BRANCH,TAKEN}.

[Severity: Low]
Does the commit message match the events added by this diff?

cpu_atom BR_INST_RETIRED.FAR_BRANCH and BR_INST_RETIRED.TAKEN already exist
unchanged in arrowlake/pipeline.json and are not modified by this patch.

Conversely, this patch adds cpu_lowpower
MEM_LOAD_UOPS_MISC_RETIRED.L3_HIT_SNOOP_HITM in arrowlake/cache.json, which
is omitted from the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797314884.gi=
t.irogers@google.com?part=3D3
