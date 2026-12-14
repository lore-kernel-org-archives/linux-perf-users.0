Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271312;
	b=HVadOzNRPXt56rAfDMz2IAWZMh9ncPRQlNLzkIq+4r9L6YYXYdXbmBjf4RRtcHDxOxeg
	 QthQtX+mYMrPoTihE4rUMif9mNNygeqzrv22YclL7e2YBaSnlB1S/pNrHNlLVEki7yew7
	 Sk4+vow3tCiEmnKUrcPe0r1p3rUmJT2R+sSPIjWhnIQjMFFWR6HGlXLrROxDipDBo9Ikx
	 Sb32WE7vV02J7p0U/vnCVgwrw97ugkLbbG9PB1MQYt4ZCK2Nchfu6WYbkJrkkA3QcTS78
	 I/uYUJXvappAf3EN5krnvaTYn9/yFgHEkm5oniGE3XjvX+4VPSb+o2P3oIWBz0rQ7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=57Ufzy3ynG37pbn9NZ//ESqQlafVnTOzq0TafFWvYEo=;
	b=QYirFHv0VptNorroqOmVDrqFDU561TTaq70qcUa74aLQsoTRCmHQLmQhDrjdD+M8Ad8z
	 wMUNFFyMEnnSel80tT4pvJvtBsXPPANEKUnhsgs+CqMo813O/pO7jtpzrzosY27s1DAb9
	 bjHLyZBnSUUW7Ht1wP7LkfHq6SU6c9I8VEWUVxtYPyGXyK8x2opL6E0mr9HjIbaxNgZCD
	 mxEEKCUHLfsmr1PWNOSTnp4dQaqMIxMLMB2a9rsrKZSYEODSRGxSRQr4kTH3dYqUSH/2O
	 4j+0cIWDqIt3PKvdPCNVWwPBgF5SfHWFAKqpKMPrclh/sxZJdXZWZIo4gIRDH3O7ddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="omFkr//8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B0D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omFkr//8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42811F01564;
	Mon, 14 Dec 2026 18:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271312;
	bh=57Ufzy3ynG37pbn9NZ//ESqQlafVnTOzq0TafFWvYEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=omFkr//8qeCndw34ejG+wvyHACz4Myn9lMoNxcjvH/nbhIBXAvBROug/WBSNaxVUJ
	 +TJQKf7M0fUeYMxvwCyiCFb7ROaPlc9NyV+K/GnyWmvm5Zda+7HSGPTTGGf+2pMCzn
	 feu4yYJlIrnT96dCHDuEQZZtiZIjS5M6t5zB54foG767rcuXXn/0yuBzzbI1YxmyXP
	 RxChwGiudUwNjj4beLSnD2LTzlG6FlHLU4ry/fIukZYUViFc8/PupaJTKVcxgCt4om
	 r2enZiK9YteSClAUBWKgVN/Xge5hweC/UkabeWBgjVTnRnW8/HH7JIctl3TvALRb0h
	 wYjLS78ydZe0w==
Message-ID: <sashiko-outbox-269220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:01:51 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 3, and 8-16: no issues found.
- Patch 2 ("perf env: Make lazy perf_env initialization thread-safe"): 2
  potential issues (2 Low)
- Patch 4 ("perf pmu: Add from_env parameter to perf_pmu__init()"): 2
  potential issues (2 Medium)
- Patch 5 ("perf pmus: Introduce struct perf_pmus and perf_env__..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("perf pmus: Pass struct perf_pmus to find helpers"): 1
  potential issue (1 Low)
- Patch 7 ("perf pmus: Pass struct perf_pmus to scan helpers"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and
4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com
