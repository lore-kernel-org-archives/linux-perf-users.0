Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372392;
	b=2bYpB+znOS0Urnch/OnxpeUDRfPqhSh5o6i78NsMWjuOjHJ+AKL7Di1bFwh+w1JUivem
	 ZGVQrLGu4VWegEZmrXYToKrI5K7mUW+JFwOMyVdYsDph70tujS2hzw++1b5eBJg4O4q9Y
	 x+kdW9oG2zwLVgUYCPCMgnQFK75JBZMowQFrYEtb6OR6BPJKPavNi0DnACmYF3umoNx35
	 c97sx39TsyQaN2ZiKNmyB62wiCh0MEJxY03+Fuf2rVa8v+4LWuZZnnbXnabKLmQiwalxY
	 +Phx1PveHDlktBPPqtBf4lLqwkSrKgwBZFIBxPSJ38AxRTOsu1j2UPoQJ7G7ZuSrXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=blIhUws0KsHVsGRdiS6St54neFbXAeYCKm9dPktcSGw=;
	b=cxPdihfxRllvnaQUSEVfjII0Nj1/Kw/8OCOWJyQsPbz8Xbtn+1HMPV3/sg/5g0k50UKs
	 B1+BJ9R/uP1BCDJySbMCO2tinngzJ/N7JTDueqYWvxLHTgkmysRzprqxUb1CqzaChG8Ji
	 GBQQkpCPSVVML20EH0j7mjGw8K6bL+V9goozLDKxMKEnv5B/7tv0JbIEcGPH9OkIhumr1
	 yJooD+yO8/xAfaZAln1Qn937my/M994lIdAfi9Np0Wxb9Yz3Po9Ki88renayW4toiJWEL
	 MkGjmjtjVspf03HBx6LKx8gYsX1SohoQnTrloieFEnYsUEurUxtcAeAPDF1yVx/Tj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiE42rfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B9A606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiE42rfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C854F1F00936;
	Tue, 15 Dec 2026 22:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372391;
	bh=blIhUws0KsHVsGRdiS6St54neFbXAeYCKm9dPktcSGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiE42rfojb6iEJ3GW5uUWn/CXwcO8Zr4c80j6pPkn3X83iPy23PvRql2UAiRh5E/8
	 unyNuHqLqpNLPIFPT43bpyxqFeEH8KeSrnD2wr2CJ+NzQyPMtkxaKoYqZgFuvWpXRv
	 V3hq60oPl4ZavbbqGj1bqIkfRULLNnqJn0uOUWpBsClplN/5Mduu9QUDe3W+8/ujmP
	 uIgdenGYvxbI81nCuasUrAyrIl+4BdpogTEQK6H8liZ+/liOOo1vfrvUi4m/6Q0Lq5
	 dgmWUUfwSBnU+ArdQgpAWo2EXkbmz9Yr6YR3r0XyFAkTU5LGa00F2I0X7LUxSOXhxx
	 Iu+VPcViOFl/w==
Message-ID: <sashiko-outbox-271502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf intel-pt: Fix off-by-one in AUX output hardware ID
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zijie Zhao" <zzjas98@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
References: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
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
Date: Tue, 15 Dec 2026 22:06:31 +0000

> From: Zijie Zhao <zzjas98@gmail.com>
>=20
> intel_pt_process_aux_output_hw_id() rejects only hw_id values greater
> than INTEL_PT_MAX_PEBS, but ptq->pebs[] has INTEL_PT_MAX_PEBS entries.
> A PERF_RECORD_AUX_OUTPUT_HW_ID record with hw_id equal to
> INTEL_PT_MAX_PEBS writes past the end of the heap-allocated
> intel_pt_queue. Reject it too.
>=20
> Found by a static analysis tool.
>=20
> Fixes: dedcc0ea6ddc ("perf intel-pt: Add support for PERF_RECORD_AUX_OUTP=
UT_HW_ID")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-kbug-l2919=
-v1-1-c63aca5a7614@gmail.com?part=3D1
