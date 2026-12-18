Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574847;
	b=DRgxLXDLqPE8k3jaY3XzxS1FBwqeFXsKhUnw4nvA1XtFGLUm6AUA4lJ0nLPj3UVEaQ8U
	 CJcAkP2TK73OCIM2oVKM6YvaLDr5VL4FlWhak/tYVMCMdixZ43ngcPdMXgA0NMxOpQ40I
	 72oa3jDTFHAkr+iyL/mdksGMvA7siuZV9VT6HG0iDaq0ko3fpZzco6PoSbjp2puViUQp1
	 RxK696D3eb//yeswvS8YkTTR3KxKptdQscuQpXhc+8KgUhmg/NuiNUHvojOKXONHVDAa1
	 PpwRvo9wiTvj9dErKvcgI63WFNX5qAKUgtwrCE//QKr++UwvqdWlZGKQiRMIpxo8zvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+6uhjA17pkXtrQQ5swh0ajVFD8rPDgepq4hltJEMF0=;
	b=v8O02IJYofiOQCm0kXYKJq+bm8Abttdeb9Lbhn8dOspwO8rSOoEIGtniLmB0i5g8JmZj
	 1RQJ1z0cxzMys6lAUzyl/wMMdiw9ZUls9q9SP1NMqcPJdi9iwkSIHZbrEvRrYiTWCGgFN
	 Iiw3MoiE8RgtUwHWu3m/PyfCtuYXyICgqcKymq+Lqp4fgVhlJPrMnejA20yv2yYSzw8xo
	 ynbYs5fERsXnFcOPCOW/t/6JVrS/b+Zhf0+fjkvTDeuWewbjsLOMYqXUyUThZu7N0UWV+
	 zPjaWv72pXldYH3jvbrvXZaGJydAPX0ASNDPV7gQTL2c6lCPVWtuM+zljNlVJJXQjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBjLP1vz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC5E606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 06:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBjLP1vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7A11F000D9;
	Fri, 18 Dec 2026 06:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574846;
	bh=6+6uhjA17pkXtrQQ5swh0ajVFD8rPDgepq4hltJEMF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBjLP1vz3qVCBZem1nTZhjCVeE0BJXww/OrP7F2ViI7OTIEWlwKSOSbk8FB2aFvyc
	 Jp2De5xO49ebMV6QDI8MESLltkAGpy2tzc+pKrZYTBuBCbkQ1Tc2QpiuKff2byJ0gB
	 pe2pILh5kMquLkOMdDfluBfeTji9mTOZ92hz7V+Tbj0aQve+X+kh2H0RYKVPliV8qm
	 1jGI4hQUhD7ozX15Q/fpYm1s5kRbtRV23jrMMt0sWrv+M5RiAhVjODu9JnH406luzs
	 2FY4+vRjz8jNFE0c/kHo57aUDki1qkD6vAVsibhhcDcFYYWQS2zTV9eIhklkttWQAm
	 j9tvCR6JrcXqQ==
Message-ID: <sashiko-outbox-276825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: nvidia: Preserve C2C counts after unstable
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218060719.418501-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060719.418501-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 06:20:46 +0000

> read_reg64_hilohi() returns zero when the high-low-high sequence does
> not stabilize. nv_c2c_pmu_event_update() treats that value as a valid
> counter, stores it in prev_count and adds the unsigned delta from the
> old value, which can permanently corrupt both states.
>=20
> Return -EIO from the helper and pass the counter value through an output
> parameter. Abort an aggregated read if any instance fails, and leave
> prev_count and event->count unchanged on error. A later successful read
> can then account from the last valid snapshot. The PMU disable path
> still resets prev_count after the update attempt because the hardware
> counters restart from zero, but it no longer adds a false delta.
>=20
> Qoder, an AI coding assistant, helped analyze the state transitions,
> develop this candidate, and draft the description. Build and source-model
> checks are not runtime or hardware validation.
>=20
> Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060719.4185=
01-1-jiangtianfeng@linux.alibaba.com?part=3D1
