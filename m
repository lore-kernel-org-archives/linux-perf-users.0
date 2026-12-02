Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200380;
	b=mnLJxMa1haz0Nwko1YfYTKxQp5Vn1JWnDR0yBeQ3jXh++fOibJDPTim0l9V4GHSxMTiT
	 WaP2UY9hPzJ24r7SD7hdtq8mnfM4n8A6gJWJm6LNRDWhn1wKsuieoExdpM59PWNzu+Zf3
	 Uk/M7XfwP8aXECBXyCxyMFQGsa/CvCsnFpBo7adkRvu9T+8y5iQSXQ+J56Tipqp4LKo4I
	 owxyIashbtrV+aqX0zsDooEO3Hseg7mv9M7SlXZ6xgIoOyMmdBwVKQU8TswxbK3LXakY7
	 t+d1OXmO3+NHg17JSS+9oDKTUYTWzt4g26IWTST8aWWStzCqasu2Tm0ZtlIBbTBIYkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IJhL+xVPsoVymL7OqJLoEUwjoTWEdKu5r/hfC8KnHXU=;
	b=ujcsE1C+acU2d5rfL6VQD3mnbShFex9VphEQJiNgKBMC0bUSouSm5nOqQUB5JGOQQnTH
	 U4xzOtEFkSEyGt0ZqWBCXDL5DyMcv7FZ8wyQP3HdPx6gtAklnCRFDFfLEV+e8YMqfbJQ2
	 oqvWjB6Rz6iyRCLcDIDfyqTIrunYVP4bITXeB5Xd+LBMN8stV5bHA3qxj2HvGRPNAEQlw
	 vLqYOiJYaseRmMCjozxlo1bDuqrAqgEJzNHoZ80Sh+qWi9FBBuW5Bt6uz5GS1ZqXoFVDu
	 ngw8jBaNd/0M9Drh/5nwb/zSYDFj1Rk4F/P8tiGGwcfLHBLuEIeYHqYw2FJqGFNYgGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYCNNTlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4D8606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYCNNTlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416CC1F00899;
	Wed,  2 Dec 2026 08:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200380;
	bh=IJhL+xVPsoVymL7OqJLoEUwjoTWEdKu5r/hfC8KnHXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YYCNNTlU5JENtEwZzE0p/YVIL6Op18Omf0+fGp9OmVYbtebw4uXBgkLnu0w3cainh
	 x31pmHddb6J0gXqDyhYkwncqEKctRGeqdJxWd3p8RfdwBQCQV9OyAYCdbpmmvdrgV8
	 2NNwp7UnTd2IUKUa+EB3R6DLSHlkyCsovyOvYJfvCYUNcPbgmbQ/HO9tF7GDbTVneh
	 uMfPw+CD1a/UF8ic1dF1lianzh2yDDJiBTXkPOLvHdwr+9HEt434H24KFtAfej7eAg
	 bfHXJGfpa2tiJy2mNAhThNH83ULN1GCQV9YCgMEsckx/+p/oSRaiuhjai61svlaCzR
	 j6npmNtV/qJng==
Message-ID: <sashiko-outbox-245206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/36] perf pmu-events: Intel event/metric fixes and TMA
 5.32 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <cover.1796199085.git.irogers@google.com>
References: <cover.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:32:59 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 36-patch series:

- Patches 1-8, 10-17, 19-21, and 24-36: no issues found.
- Patch 9 ("perf vendor events intel: Update broadwellx events a..."): 1
  potential issue (1 Low)
- Patch 18 ("perf vendor events intel: Update haswellx events and..."):
  1 potential issue (1 Low)
- Patch 22 ("perf vendor events intel: Update ivytown events and..."): 1
  potential issue (1 Low)
- Patch 23 ("perf vendor events intel: Update jaketown events and..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 9, 18,
22, and 23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796199085.gi=
t.irogers@google.com
