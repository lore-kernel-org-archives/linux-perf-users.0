Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718453;
	b=wUOO1lBr1DxQ9x++ky5NGjmXTmBFNwP9KbBfhv29gqyeeesnBozrgJniNlMl+GMZrEdd
	 +YK3/PhMdG1FpcEiBiITrEJklX9FbGvoOy7tYWE2sd+AdIsnPn55liWYtYGvfRHunhaJK
	 hkr13pOfeZKUqGiB/jQKfxmRfVTGFwU+QDWnfQ0a4+wwSMz5eJblrUUJ71smx15+jbt2l
	 03IVY7eGBFb7LYhxY5BVrQouG9NnLF/xA/ckke18ZTnRVMjvcvXxbRA2zqPtaK4G3+0nf
	 JMwtSmGUXR6FzP2h+4T34PAI+CYAcAIXHwsSdM+TY8LPBBeg4zu8XxeLCnKdndYgvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sNWKmI2iFDgPhjd/H2vQYnOH2kMg9qBejGBevqOmK90=;
	b=lIywqVWaBS/XUzRTuSEJ0qU1iZuX7E8OJM9yD4GOJEfYqhrUWSvCAc2PgDch4VmyA6Cb
	 7a/N/ITE3j51fNmuokcl98npRBiXSvJZFKly7AWbj94aV/DL9/ysQ7i9L7mVMQGh1+EtM
	 hKPsHH0Eqv763k26HZJhIFQ9Wj9pB1tH8EqFMO/96ReMhsvYNtyKmL8xtGu+dKV4MbLlE
	 hrHPUtAZ9WGBFknOjwADWlw8SWwBwyfTq+verUH0tgpihcIevrTJzpzcRVR5iwSZAJ6W6
	 bQjN2KVq9N94+R39W1ioblreUjvxWVQ8quiDGye54Zb7L5CfY8F1sjRAsE+1k86gTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYlrzLQi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E5606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 08:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYlrzLQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930441F0092B;
	Tue,  8 Dec 2026 08:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718452;
	bh=sNWKmI2iFDgPhjd/H2vQYnOH2kMg9qBejGBevqOmK90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYlrzLQiA/1ZJx6LRvZb71AG+385cPAhIxGVGBS7693Cra/cWgMjaXTyM12OfzCnd
	 M47Yz7zXLlm6EaFjKEJU442hZGVHT8tu3JpYBbwcmwNfs3gZShZPkF1/Zy0B/AuVkL
	 nVE6ZxryUL8NE8L5WQ9NYGBPq8Ykkt3iQ5qVDqHg46/imjRAW53Q37vgM6QMU6XbD+
	 ykuCBvnYNmOwS4slZeQ2TGgYIOPT5I2SI5dar/EkXKe4J1zkV6djrR2jXJCJglkodr
	 owN7F/hZr+hZrZ8H/hGBzK06yuFesTHjpWnWP3wQ6BCCztEPQlqx/kouuJpAKSXiMc
	 e3Dw51RnV12oQ==
Message-ID: <sashiko-outbox-255977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across
 perf_cgroup_switch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208081151.347658-2-bestswngs@gmail.com>
References: <20261208081151.347658-2-bestswngs@gmail.com>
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
Date: Tue, 08 Dec 2026 08:27:32 +0000

> perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
> perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
> perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
> that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
> to 0 via event_sched_out() consuming event->pending_disable or
> merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
> EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
> non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
> x86, a later active hardware event never gets hw.idx assigned by
> x86_pmu_enable(), so x86_pmu_del() accesses hw.idx =3D=3D -1:
>=20
>   BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c:1=
818)
>   Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
>   Call Trace:
>    x86_pmu_del (arch/x86/events/core.c:1818)
> [ ... ]
>=20
> Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
> Cc: stable@vger.kernel.org
> Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208081151.3476=
58-2-bestswngs@gmail.com?part=3D1
