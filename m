Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986098;
	b=nVkeokNVrE6yXKdQou9rGo2s0bCuRuGpQHOrahTWr2dpRgFgW+LwL/yBCJvbcqbT6sm4
	 tA4zlQMR+ItSErwWYsJToIERPrqBXHhBaI5nYzvKpJ6LIe02B8WWKz4RFgSR+AYc9WOtC
	 0/vppIOM4OVUvIL+YR391VYhr/1fALz8fmeuBn0atkhFsI7xEb7I/TC5eHMtBKYgxRLjk
	 Yn66fLW/9TrnVGBETI5CY75wGsgL7dAuwfaxyJ6aHt+q8Mc1yBi4UkWiiKX1JkROrDB34
	 pfM44ovPmOX6Aqmw3RJTjdOWOnfGbUSyPJbDC49d9Z+LOWF1IAlYXcpHQpwQmsdsLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gx/3eKZy64cHxDqQO+u3qop40NGihWaEFynvXrevaBg=;
	b=sAL+o1082qDmYyBqJiIpcJqaWBfPgw+Km/o2qfoj9EovYbOAuk6aqrqGsAuH+90X7+HQ
	 0Xwa7Rpz2kgsIdyJZ+p2ZPXcAE+PlGWT3cLke2ilTnBFjEZZCpVZqFJaLTwP96NJ1hAVq
	 m/mLM9PfRbejz0E/5dSUG7ihH1J5KtD1H8USo+oNAJlQKuW05AR+Ym+sWd85OIlWFrf84
	 Neq3naitiV0mVSwBm/5C3lcZ5heKQYf+yQDSQyrFIkRUYfJiOsdR/HaBLZ+1vYaoFa+9Q
	 YtznOw0wIbsZF6Q80z53D/KWMuD3Sa4jrQnCz6W12lqRY2BTLgGjTSzpEtbzjTL3AaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kouMp1IA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D2C606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kouMp1IA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEC91F0093B;
	Fri, 11 Dec 2026 10:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986098;
	bh=gx/3eKZy64cHxDqQO+u3qop40NGihWaEFynvXrevaBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kouMp1IAjeS5fmLBhh+Tghzp/U5PfXV5tthu5dJaDFiBc9iwRHgQkOlRoSiAeXKmb
	 u2qn0c6t1Z6eRzQyWANL7+VgCr48MwX5CwnRCnGYNNQF/O4ArjnElShA3XATRLcN2t
	 E9kgJmxYFeqoLnE4cez5nK074o8UFzITGQRvnX/l3ekpU5Re8ki42E24KJ91uVuOts
	 UqncSS/Vm2C/TAWlVePEKfDR4Vp0jhmfK8ONt8nh1JiTj2IAkNGCFsVklNIVxmsbYV
	 AQ31yfLMTAPFrpu+bRXFEAwavYejbmUz9wcKYTYOXZ9ntEG0roDnlnoSPN84G5bCms
	 y6b0Hc690LeAw==
Message-ID: <sashiko-outbox-263153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: arm-ccn: validate the comparison mask index of a
 watchpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: arm-ccn: missing Fixes trailer for cmp_mask OOB read fix
--

commit f6ebada058145b483c768a70c626490f1c4fcd71
Author: Liu Chao <liuc63@xiaopeng.com>

> perf: arm-ccn: validate the comparison mask index of a watchpoint
>
> A watchpoint event carries the index of the comparison mask that the DT
> should apply in bits 30 to 33 of attr.config:
>
>     u64 mask_l =3D ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].=
l;
>     u64 mask_h =3D ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].=
h;
>
> cmp_mask[] holds one entry per event counter plus the four predefined
> masks, and the field is four bits wide, so a value of 12 or more makes the
> watchpoint read the two masks from outside of the array.  The masks are
> then programmed into the watchpoint, and their contents are whatever
> follows in the allocation.
>
> Check the index when the event is initialized, next to the other
> validation of the event configuration.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes an out-of-bounds read on ccn->dt.cmp_mask[] introduced with the
original driver.  Should this include:

  Fixes: a33b0daab73a ("bus: ARM CCN PMU driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101653.1859=
825-1-zhugl3@xiaopeng.com?part=3D1
