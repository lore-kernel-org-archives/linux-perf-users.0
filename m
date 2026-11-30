Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007340;
	b=VmoyPJG4yqSvqodmn8OttuIjAaTlB4zHmvK6DcnL+vHNdKyHdtTyScqaGsg6AL71+pj/
	 6X/g+W2s9hS21YBgju+7qRXj6yYv2VQ/hU3MTmo5e+GFSXOSkjvk3iFPedUqwTupcGpWX
	 dLAizYCn3p5zH45usbtzQb1S3y22EysgDBOS0Yma/hJSfUBaorKjYjuScxv4f2yyQxlI6
	 yEmGym5hXxdkctnWS8M8v2VjVIzDZvHSid04pTP1Pi5FymozwZVsV4r1gp3lEMDlml0iL
	 oUdVsEt3/v+dG0VYCwIQKL/IRfVUVUbGwMsAiNwYLJZ4prkgj9M1aSYeCyhcBsmE2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eVBQe7439ChBD7NGUJAQMdrEmM3QG31fY4g3iGHqAA8=;
	b=dG1x9DXqU5jurniTDFjByKzhKwD1nmh7xvDuQ9lwF8lCh/0H/UP90SDQGgZ1IMuCCYo+
	 W/+5XGfF+PylOrU2IbTqT0yj0su+f104MWu1pocsaHcFW/hSewbhVWY63PfxzlHT5omHs
	 xnyXBdnQTUnKi1q+GaD2HuFP8ZvMaxpyLlru7bPPxstYw+hcPkDutV2cwDXvc3S/HgaVI
	 vLGqliygFzIKXpO/ggh8VwcyKOJCkx/wqX2yQ+SfbYj9z/dGjQSnQ4OP3vEVs7Zmupu1C
	 zYJGNYF8ImYhqiSCZ/vtwCnDQ5tHGBa4z1CRjttwmjxplZoGgmgRXyPt9a0+bmlnPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0SdNhJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4878D606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 02:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0SdNhJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B325E1F000C1;
	Mon, 30 Nov 2026 02:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007339;
	bh=eVBQe7439ChBD7NGUJAQMdrEmM3QG31fY4g3iGHqAA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0SdNhJxp1fY1lANKTv8Bn4gb0HtwZfzWksWH3OURJqd865Fxw3BgM25knzoKLcDt
	 OsX7876AAeKlVi3BS/83igwFsYDXM+qkRPJXBAZqDW27nj0VYDyUtDaKHY1ZisXtJa
	 SqdHERICePtz366AdCwyg6BTq1lLDZDQA552TZgEboOMYqTkbbO442jJXf0ZHwcnTl
	 S/U2smefOrxMU0Pyi3/2QadtlPkBRNtDYz6McWmdzi/h0EsD5HLh2MGXTyRyOObddZ
	 9/Cj+Pz0CVM7i7zGvKTQn+SA74xFZ/x6dwZbh4jMPXx1r/l0maCgq/nQSV+BbNzv/m
	 WPi6Nr7NBjmNA==
Message-ID: <sashiko-outbox-240274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Drop css reference on error in
 perf_cgroup_connect()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hu Xinyao" <huxinyao@kylinsec.com.cn>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <AE58C99DB2691EBB+1796007158.199052-1-huxinyao@kylinsec.com.cn>
References: <AE58C99DB2691EBB+1796007158.199052-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:55:39 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> perf_cgroup_connect() acquires a reference to css via
> css_tryget_online_from_dir(), then calls perf_cgroup_ensure_storage().
> If storage allocation fails, it returns early without dropping the
> reference before event->cgrp is assigned, leaking the css refcount.
>=20
> Call css_put(css) on the error path.
>=20
> Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/AE58C99DB2691EBB+17=
96007158.199052-1-huxinyao@kylinsec.com.cn?part=3D1
