Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574522;
	b=eRGFxk/8Io+C4fQRVgle2UcZZi5Z5lFHcsalDetQid9uL9i1hIYVAZjXIvQe7SY149qG
	 xeJJGKyzBazz9zQBvq0KtC/FJym7yWIlW4s5e2q0RY2GOTW8la1Bx2VapiDg9yS7AUDlq
	 +JSQCZ6gw/y6pRTl7wMvWHeJLjVjHLCp8aJm9WSoxy3xHA6i/LEpi9W+xxTejqNySIb83
	 GWUivf5pop/QtlXMdG0SiQRC6Nlqt7wPcGDpLOIdPg6wFGg5eINGQQUkh12HwBRJZvvie
	 fvbKH5U2zbUL1LR2/WvrwPGBhiAwYxf/2WKG8j1kfu5BxqVq/DtVwoyng9Xdmvz86ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=azZ20muqqoeVXXAixrA/UkGFrfie8G7BJGWgddfLy4A=;
	b=O/o5+46TM0dnzSUBHKTcM7F5WPkTfLq4DezM0XxVT9bElDH/2rxuQjGXo2OtvQh+ckYD
	 bjkkqqLQuWGWOQOec6W+2P1i4Tm4ga9SSB7tgiO8qkBQBNabXv73Cy0X42YLqO4Rz4erx
	 Xv9sdB/6C5egXdsIpvdIsWS2jqLaEVx28i5xSKbjyZmV1tsd6tzwHuITINcjFeu44l3yD
	 PltvhWnYALpUtWAMSdqHEs8SW6ZCnipqxNNeEMp07xQD6v3LrU/+d1p5cPfdGoNMYanNa
	 L/NZOM8jcdi/Yo/7lDCKw4rw2Gor6SwaQLPDf/Tz5MELirYwrnEGenFSmqZkaRzYvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fC//T8to";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA51606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 06:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC//T8to
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E771F000D9;
	Fri, 18 Dec 2026 06:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574522;
	bh=azZ20muqqoeVXXAixrA/UkGFrfie8G7BJGWgddfLy4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fC//T8toedChmhHoEs/wavkODQ0R0C41qUzOhNku2sjjtyZctuAUhALGfeDfP/nL4
	 sZrYY2gmeD+yrbMyq1qVzvo3hwekDFLfxHdYMJ3x9d5gBhIAx3l4QNJN837nvpoa5J
	 DilX1DgnZ/qWZjSXCCtT3Sz19Ltf016HdwJOGrI0dDuu/kPK5bfCRRAoe6Bg+q1mpQ
	 e+g8s8cna9TtrBB71ugjM7zsQXRj7Lm5xjCHHhEGjZlGXSgxv8EmI47UsbbglOlCAw
	 e+i58Gv2jzlmvL0LrLuckI0Taln6nYa3ai3otcHCCXRqRnnZneqPikCmMRkQA0A6+n
	 rkIX0Idp5tPjA==
Message-ID: <sashiko-outbox-276812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_cspmu: nvidia: Use UCF cycle filter
 defaults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218060807.419054-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060807.419054-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 06:15:21 +0000

> Programmable UCF counters use ucf_pmu_event_filter(), which independently
> selects all sources when no source is selected and all destinations when =
no
> destination is selected. Cycle events instead use the generic filter
> helper, leaving the unspecified class at zero for source-only or
> destination-only filters.
>=20
> Register a UCF-specific set_cc_filter callback that reuses
> ucf_pmu_event_filter(), so cycle and programmable events apply the same
> independent defaults. Other PMU implementations and the shared callback A=
BI
> are unchanged.
>=20
> Qoder, an AI coding assistant, helped analyze the filter mismatch, develop
> the fix and source-derived checks, and draft this description. The model
> and build checks are not runtime or hardware validation.
>=20
> Fixes: f5caf26fd6c7 ("perf/arm_cspmu: nvidia: Add Tegra410 UCF PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060807.4190=
54-1-jiangtianfeng@linux.alibaba.com?part=3D1
