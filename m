Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044126;
	b=Nz9t9xdxy86ni3mT8Ho/C5NfV/hYole28/ZvRbgZCfkh0DtebWsd1eG0Gi5mooqks52r
	 lt2Kd30iqZJ402UJ68GAreuR8yVg7KvT1X0DIEH7TE9a0vpm2fhmuL0uDjyT3HYCwls9I
	 tFoiSW6YS1ZfNkiBUtqR5qrlPb9+JiZlAmEK5q6iK6xtfwl8wqD5pLz9WYbjp6b/X6tqZ
	 UrNHyB0qkibeqh5Fxj74MllXV1OwwKzcbw8ggatrXGZxUDN1VIg5DB5LOsH/7d6uG2Ozi
	 Ev0uTOpRvFXUSFrt6/EzK/eyYcnT7pYz8GL9sioFhW7IBts8nd5x38MOYi7tZRkBjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hKPfqT3g1MJvlnfE5i0xIhC79FaCiSnpzF2T1c1muTw=;
	b=bgsuuthFgvr/5a0XewpmvM7PveuyPYT9I9gFnT7ZCK0UibjM7EMk5WAgKZHW4TtQHLlU
	 u4Y8Dy/FPjy2GaeLHFsePnSwsiIFapKaIKT6o7ojTk+QPuVmFRuUEONNXox+jM605UxgX
	 0eNxz9MVu6PIDtEVKqhxlWrRvinpRtSMXCVf5b9MYMDE4Nb/YHr1ONbpl86pBEAUzblKL
	 cjZFqy01eZ6fm8ZU7hMlFRDiqzw/PssllRkYu1sIKPGWY8T/pZ3xGTL9v0HJ00sMZMu4Q
	 OPC6thjfY4XbGZsPKFf4Wxz8drsFSWYeVGftzF9Wj+cT4QhBXXnQ+9ZSphuz/0TsjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/HMG6ac";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247C3606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 13:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/HMG6ac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CAB1F00899;
	Mon, 30 Nov 2026 13:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044125;
	bh=hKPfqT3g1MJvlnfE5i0xIhC79FaCiSnpzF2T1c1muTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V/HMG6acu4Z5qjM/KKt94BKj31UmG18B2xtT/vefHI0nzr07MqM0xSEFraT+Lmchm
	 0IehSTKx/OGx1qAnFdL5OKZqkCmAmjCoDQMPeyb/lJF8dg8ya7k5NxiXJyeeDfqf0H
	 Q0rw/w1cz0Ybc0/Md0iAbSrPOXbAY4U/aK//ydk9+IvIs7UpO5oMhGNLB3hFuDcxzL
	 MpzOoIIGqrEKxQHaWXta9aH1ocBtIf7T8jyNFGsXau1YGcYI5HTytrB5t8EFbmezVR
	 T2B4nGj8y4M/VoqaBTQbRAntVZjGSqyp59sBGUPY4OL2URwQJJWJ2DmIIc4ejMUie5
	 MLyEr9RjhJhVA==
Message-ID: <sashiko-outbox-241161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] perf: PMU for Arteris FlexNoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladimir Kondratiev" <vladimir.kondratiev@mobileye.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:08:45 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, 5, and 6: no issues found.
- Patch 3 ("perf: Add Arteris FlexNoC packet probe PMU driver"): 1
  potential issue (1 High)
- Patch 4: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-flexnoc-pm=
u-v1-0-76c1ecf6f188@mobileye.com
