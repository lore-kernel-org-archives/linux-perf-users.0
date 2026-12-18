Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573182;
	b=J16danntgAaFGzLJGSdwrSyip9R9Hnii4yibvKYeEN+XvQm53AQQqoC5OBGHg9WiAiRo
	 GOL2hdhTbeiuPSeuHza2v10JvbGECzw5Hd3Jmc4Yp5wgeUptKIaiMPTK7bVyktPIkbbwS
	 OvxSnPj1n56CAad9E4jfCKIBCSh2SYwUksEVAKdshqSaUi3KqMyvkANJD1Qq/Q7dntMOw
	 Ggatin32J3p1OcgrSMvnDv81bjQ+8IMKLwoFXzPJe4/yNx0Ju3bOhy/BEB7Rdx0yNvr2D
	 uW1rxWH+qkovBwzfQowPQy31DYr13QoMDZQC2ky5AAICwnCqhQjZM4Whbwp4PGIsBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wd92XWRcBk4agPWu8zu1KhZ+eA7QapT5jhQfDYu71aI=;
	b=3TMpL/nDMqhJQCPQAVvscBOHcvbpgpIEccQbQl6kOlXHS6CAT0wRIvHT3xIsiFc+S1cS
	 2P1ANDbeSj2Y2yhlp9KkHVvrfq00kGh+Ka5B1mRCG+Wc/P2cfKW7Yt8z0Q42QnPP3SUhs
	 Evt6fGTSRbE32+WC3/tPPJsyOgrAdNZgdfpXAEsZWLcy1nIFOdzxgJp8e6Coc0ljGD3DN
	 UGv/Pn6i/kvNEUMcpkhL70jA+GGl1dScwbDrboFzCb6AZo7lDOj+z1KJ+3IJgVmdoO4BA
	 JNXDna70q8ZlvsRIqJba9XXgDFcuowPdK+lTbLjZ68qvoEABhBgEwn/K/o91K9Bi4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFD6GDQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC18606A68E
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFD6GDQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980E71F000DD;
	Fri, 18 Dec 2026 05:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573181;
	bh=Wd92XWRcBk4agPWu8zu1KhZ+eA7QapT5jhQfDYu71aI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lFD6GDQPrEPgPETjnd/qlg6UOPHatpWxFomvX3khUK5faGTTidpimO8mD12xLob1f
	 RHcnvYJbfKFl6POvtYtwPeGKuX+wYK0p3YRHb1cvzY8cug/ENDGKrwlJeg1SNLVrKh
	 cJrYGS3KCO9n+ZCcpXBrMPA5mi+CJwgEcSijGtOyVp1U5HM0uV1CSwdc4//IvYdBcG
	 ZPHMLAw/81e6rfWj1zSwWNnNGXdI97Luza+D/URMtvp8gBMo+ZaIpXeZrEvioFwKuO
	 4+feHo1GlYg8Z9XNSr5FC8oiBdpaWJwC9Vh15NqZhB0MzrXLKgv47roHuDwYLG5WY2
	 5oX9XqiUvvlfw==
Message-ID: <sashiko-outbox-276790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_cspmu: nvidia: Reserve TGT address filters at
 add
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218054329.386807-1-jiangtianfeng@linux.alibaba.com>
References: <20261218054329.386807-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 05:53:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf/arm_cspmu: missing Signed-off-by trailer in commit message
--

commit 9951780e71da19241e00a60e1e50aa790b7a6c80
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf/arm_cspmu: nvidia: Reserve TGT address filters at add
>
> TGT address-filter slots are allocated by set_ev_filter(), which runs in
> arm_cspmu_start(). The callback is void, so allocation failure only clears
> PMEVFILT2R and returns; arm_cspmu_start() then enables the counter without
> the requested address filter.
>
> The existing validation does not preserve an address-filter reservation
> across stop/start. Stopping an event releases its slot, allowing another
> event to consume it before a later restart. Since set_ev_filter() cannot
> return an error, that restart can enable the counter without the requested
> address filter.
>
> Add optional reserve/release filter callbacks to the arm_cspmu add/del
> path without changing the existing filter callback signatures. Reserve a
> TGT slot in the add path, where an error can still be returned, and keep =
it
> until del. Store the slot in event->pmu_private so every start programs
> the counter to use that reservation. Stop/start no longer change slot
> refcounts, while del releases exactly the slot owned by the event. Other
> backends leave the new callbacks NULL and retain their existing behavior.
>
> Skip cycle-event reservation only when PMCFGR_CC selects the dedicated
> cycle counter and the core dispatches to set_cc_filter(). Without a
> dedicated cycle counter, cycle-type events use regular counters and
> set_ev_filter(), so they reserve address slots like other regular events.
> This keeps reservation and actual counter dispatch aligned without
> changing the dedicated-cycle path.
>
> Qoder, an AI coding assistant, helped analyze the failure sequence, devel=
op
> the fix and source-derived state model, and draft this description. The
> model and build checks are not runtime or hardware validation.
>
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")

[Severity: High]
This commit message is missing a Signed-off-by trailer, which is required
by the Developer's Certificate of Origin before a patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054329.3868=
07-1-jiangtianfeng@linux.alibaba.com?part=3D1
