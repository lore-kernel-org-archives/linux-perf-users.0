Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234816;
	b=ZnWEJov8srVFHiqPLz7SvV95oe0PtndURxN0eszqWFdK2UQgeZsxsyHPn4oqjBRQkqU3
	 uKPYiszIY7idbntf5iN/jgij2kL7iQGUvnkpUfrKsADVKSM2Rnm7pVS2h+2RFtFVNYJHo
	 Sj2kMJ1URrP/s91Spb2omm4MfXeKjZbgP03uxod6PGx1XzE6YNbljSEZLj5uTIt6c2Lzw
	 ryRPMtShyepwFW5gGewW7BgrlQdpJg1GNTKLnrY1W+S89BTwdxHP6VDuIgeI0Gp+xEQXx
	 ddEPTLQxZhFDjyB6sLOPVoRSJ6WqZ9rxgPL8TCTbk+zvxO6YW6VsCvYZFEMebibkPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aPJ8KtXztHicLWsL9sPhVCfSPywZqFSFz1n4zHeBSBw=;
	b=3P4j6qX3pwrsTEWEcnItHhhUVHzL0Y3kNE/TzGzrznFLlW72lyLjbgSlk3446B8i2dE0
	 5g4lXX/19+Qn85c4iXv/fxL2j2eePnz1pN9kGB70zInGtPFfAZrATDibDV4NHkCv7mhL6
	 oHv7o4qlvFeIcF9Xu8uTaRgbK5JkE/jKiHlTZagWI/PcU9pJo0UW9LUTUP3VSAYqSv8IT
	 2ZxyfU+t7XeDOPH43IePNxq9r3mMK9Kiw6cKTPxb9vjMVM1WDq2RvCucWoQVemlb/wO43
	 ORLi1iFCRQ0xJrilh2uYs77rUN1Ldu16JpzRBoLMnkINdTY447r48V6Nt9Wgh3W1Mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxihraHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F2606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxihraHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD241F00936;
	Mon, 14 Dec 2026 07:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234816;
	bh=aPJ8KtXztHicLWsL9sPhVCfSPywZqFSFz1n4zHeBSBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JxihraHT+rrSKIPULsj3HU0+R7RbZYEXB4zmMIvnZwyRJgdG/Pfl1Yll9FAceYIVK
	 Qk2VXsdg7kZF8YnYCEPYmvSts0XTpmCaIn3LS57oZV9fQcwEuFtK5KXIDBUwyOw6KZ
	 nRK2LvpHAx2DhqHH9lSmfUuEEpDzU2Kh53G2XenU+hYErEdxw4BydS7WmRH6XFnY5D
	 gFJqjZbjrX41L2fJHVhU8pIF0ovNsyXguNO5ucUJXDvXWPReC0CU9fo8Iv23CGs3Df
	 tz/AYq3UUgoqY48EKxX4rG48mMTLzChdGCoU7ZAcERPZm4T6eerJShQ+jTjon0GoCM
	 diigoi/bwnlHw==
Message-ID: <sashiko-outbox-268036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Expedite the grace period that enables
 perf_sched_events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev>
References: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev>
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
Date: Mon, 14 Dec 2026 07:53:35 +0000

> account_event() enables the perf_sched_events static key when the first
> event that needs the context switch hooks is created, and waits for an
> RCU grace period so that every CPU runs the hooks before the event is
> installed. The key is disabled again one second after the last such
> event is gone.
>=20
> A perf_event_open() for a task issued after that idle second, as done
> by every "perf stat <cmd>" run, therefore waits a full grace period of
> several milliseconds, while an open with the key already enabled takes
> microseconds.
>=20
> Use synchronize_rcu_expedited(). The key is enabled at most once per
> idle period, so the extra IPIs are rare.
>=20
> Opening a task-clock event on the calling task and running "perf stat
> -e task-clock true", 20 times each with 1.5 s gaps, on a 32 vCPU VM,
> three rounds alternating both kernels (median of the round medians,
> min-max in parentheses):
>=20
>   operation          before (ms)          after (ms)           change
>   perf_event_open()   4.68 (4.64-4.73)     0.76 (0.73-0.78)     -84%
>   perf stat true     41.96 (41.76-42.09)  35.45 (35.04-35.77)   -16%
>=20
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-perf-=
sched-events-expedited-v1-1-77080f702c9e@linux.dev?part=3D1
