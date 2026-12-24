Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098118;
	b=IbAHD9yXfpXvCtJXudGoP4zDeFuDejbPiXfiYjpA6PQR5jbgiDEoF1hzE/crTRxxxclc
	 s5p6ZNwBX0/zPdOHIIkEfhR6SakdTchrutxjOlf8EdhkfHphOeW3n1TffzyDSruvGSa5K
	 jc1YlI1eUyQb6NV9dMM8jfoLx6ZHgVdbzpdS6RAyivmAYDZLltKJd5YQxM8MDjUvuJOlH
	 tkPfsVfx1EKEVk82pWUufCePro0JUm0h4ZTwQRml9+BsyD5v17xLAGZWaHl4DHI/ebvUk
	 X2828R+YFzLtHmVOI8PZzaleJBd09nuBoz0dmOkqfp5XdKgTw/j6VQMBGPw8jaX+2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wSE06RixsAf+K3xXNZRhb9IMpPLg+Vuq8buVnRL/SEs=;
	b=BbWITQ8dy34CoTvHfvUhGcGHkldkToUucSiX+tNwraK2G2jI8pgRho9qUS4Wrvlcuteh
	 HTzIWIoGPnLRCZ1VJSU1nNI2ZdTwrRFv9k5ciB8WzmAbJ2xGYv+oThWJdtFmSuKEGJl2s
	 xzl6AZ8bZRCmRBsjZ+mY2euKnmZsNSYJEyiONkntoWRPGvYOs7W/YSk9R9g2tp4niB9ry
	 d5N/GSY/NXfPMyD9cvcr/5H71SwzX2OLP3sI+4s30Ez6c48tN+GlaybcmpPrtANz7qZsW
	 bMo2iW5FHvsICczvQ0/ZoGi7vw+vrtqr64LY6t0K45VqCh7KmBVvVj13eMUqDIkY1/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8gFe33h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D12606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 07:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8gFe33h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5901F000D9;
	Thu, 24 Dec 2026 07:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098118;
	bh=wSE06RixsAf+K3xXNZRhb9IMpPLg+Vuq8buVnRL/SEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B8gFe33hzqz1yIxf+PhEnYyAMuZHJq8OYfz+v5G+vPolP+5RYfzeccCn/gQOphfzm
	 fNUaVBAMQ9ytQP6emN+AZfC9NA6U4IkC7zSOMh3d8LSG8giFwjCF9osz/e7vEWitld
	 jf81R++Fu5tXqTapQ0A2Mvm3YQrxrMf8lMEdWhewO1s0IdMUE3CI15kWNAZTGRU1W2
	 DUKJDE2I6UP8B+YdqDCb0E8B/7/XHNkASYbOZFuRAna5/5gOVZMKHPnHwnszK0y8m+
	 5nnuXV7suMeZp7JNM6RL2wY9uHbc8qFeKJWIHoBGizoYcbuR+pG7nZ9JIYpwgwrh1h
	 1d5AEmuCqEhIA==
Message-ID: <sashiko-outbox-287017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224073454.2881625-1-jiangtianfeng@linux.alibaba.com>
References: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
 <20261224073454.2881625-1-jiangtianfeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 07:41:57 +0000

> Commit 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id
> matching") included variant and revision bits in every match. This
> dropped the existing product-only behavior for legacy PMUs when either
> field is nonzero.
>=20
> Restrict product-only matching to legacy products that have no exact
> variant/revision entries: 0x104, 0x105 and 0x106. Keep exact matching for
> 0x103 and 0x2CF, which are shared by legacy and newer implementations,
> so an unknown version of those products selects the generic
> terminator entry rather than inheriting another implementation's events
> or operations. Add the observed SCF variant/revision 0x2CF7B000 as an
> exact entry.
>=20
> Use the existing single-pass per-entry prodid_mask lookup without new
> helpers or hardcoded mask checks. Document the table invariant that
> products with exact entries do not also carry product-only entries.
>=20
> Qoder, an AI coding assistant, helped analyze the matching policy, develop
> the fix and draft this description.
>=20
> Fixes: 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id matching")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073454.2881=
625-1-jiangtianfeng@linux.alibaba.com?part=3D1
