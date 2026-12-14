Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237011;
	b=J8+vwOYXK/vMU2UdDyyxk7UcArqjE7gnrE9087LBpX6sLZLMJMBcMjsz/fNCCR3sNrLn
	 1NGIf8advZOeyJvevLUinyYtU2iniZ1A/nUQO8LPxXPZvYl9IXCg5X6rNHmxsqi0NlJ7I
	 gt1a+9DpuY/VCdee4Ef5JB3qljnPzEVAAEuABAb6nazBME3RrFAwtn+T5UvU/hp4CpM0G
	 QpYnsjMq6GeuABUr4VzSdy4AsQ2T831nb4Ujrxnx1m9rOWjXn8cxj7zSgTvU56HkFVTAW
	 K8XYJiguBmud3kK0AnqOb3t+Z3zxJ6yR1NpP5tIM4IZtIGyH02AiYZ7YUHT3yZDZS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QlkTiCoiB0a6m8uURTEGIfLeDO0xpMgQ2y8rzZX+yOU=;
	b=zqRCBqjJRMQlY09OiEwId0Vsf5SK6lyOWahXjMVM8ZnTD5wyvCdKWR1nzf8HQWeuByxw
	 +pRoyYd4aurkf4qGfIg9MpxzTtccR4B8QnGJPa7+drkUrYY3NB3jClRDSl/x6edL28Bcx
	 ki4okFkjj+3LmvXKrq+fC6/mvgk3EZV9xc9ZvQrtdPJfz3jz9b98u4JOsq90Tqzmwsegx
	 yl8MEhx5NtfE+lSQLffH1V4OlYcKJRL3c9Yq0mwVQpflHXjUoW+gp6nZKgfKF+uu8gYJZ
	 E2FRLNwQrtHXuWXGk9Qb+64pD6pFUGV75d8ArN7rnLx7za1IPkzzyDggapjBILzDsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCodx5px;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A7B606A330
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 08:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCodx5px
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7DF1F00936;
	Mon, 14 Dec 2026 08:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237010;
	bh=QlkTiCoiB0a6m8uURTEGIfLeDO0xpMgQ2y8rzZX+yOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lCodx5pxMGRxDYuNOaXUBsL4ScLmYbvQZDOSYQARfrknr9IO6UZvojxS/IIwAC0Ax
	 IGffKa5d54mf53GqFv1utpI+xHXwkc+WNhSDnlZ/4Pu7CEmDQlo2EByUD3MxEAvR7n
	 4zfevxgkzTbicWBNM8KTxGhgJ5oHNvPWVtdP9RXATZ05uGDyF07Hg2MkShWl1z28bM
	 NfOoOSQ8Nh025Mi+mH/6imgS6YvTZWhAa6Og8cRdY30gfVukesevEUTNGlgMJOyASl
	 rjfvbEJ7RVFBVQzQ8ESiwid5kd18kSPkRX2NZnqqIScUgBJoJlN5kEV36B9opEOW6W
	 gjpa3lDzlJUNQ==
Message-ID: <sashiko-outbox-268105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: arm-ccn: validate the comparison mask index of
 a watchpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214082235.52808-1-zhugl3@xiaopeng.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
 <20261214082235.52808-1-zhugl3@xiaopeng.com>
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
Date: Mon, 14 Dec 2026 08:30:10 +0000

> From: Liu Chao <liuc63@xiaopeng.com>
>=20
> A watchpoint event carries the index of the comparison mask that the DT
> should apply in bits 30 to 33 of attr.config:
>=20
>     u64 mask_l =3D ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].=
l;
>     u64 mask_h =3D ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].=
h;
>=20
> cmp_mask[] holds one entry per event counter plus the four predefined
> masks, and the field is four bits wide, so a value of 12 or more makes the
> watchpoint read the two masks from outside of the array.  The masks are
> then programmed into the watchpoint, and their contents are whatever
> follows in the allocation.
>=20
> Check the index when the event is initialized, next to the other
> validation of the event configuration.
>=20
> Fixes: a33b0daab73a ("bus: ARM CCN PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082235.5280=
8-1-zhugl3@xiaopeng.com?part=3D1
