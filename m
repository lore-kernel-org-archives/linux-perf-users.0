Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957068;
	b=dii+6+OhGrzW82177pSuyB+7YY5JKKTeRZHZY7qyr39n3/4kCW9NXGHeaHUQ89nN3uDi
	 qnNb9gEzSCSdHg5JnR2zjlmZvfID2jq4HJFMv1Vg4pEA7SV7QIP9K/WDBwoTy/QQnTOIR
	 7ZZeKFf8x0DMad6upqwiFPG+4yZWAG94JbWIld+NOyVGkbp/3lmONZW6kjeVXQcjIqIgN
	 Nhci0ezWrfBn9Xec4RN+HNUUkerletk3tP0G7dHeW+p2XMnFF9TboKtyvUPF/9v7HkRN8
	 F7CI13o4GPJf17Nrlu7hLvX79T08MP3pPI9ihN8ve8uu+8uYXhZGooxlHYPaSSLO2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IICnuUglare6umeR+wen3OaMU3acuzVw8e7y2WcfxQk=;
	b=CZmNUlcMIarK9GI3mgutXnIL6OSxhsG1pvPZ12S2IMnFJp82v6amJVF5ta5HmmqU95sF
	 +c8+CF8SKHYz+V9KxDWjMPN6hhCwp0XY49037JuT4Kqo7kd8hkV8O9h5+f8XZ7b//WcfF
	 92hNdMuQE8G8Hov2vKeW/+NvO1ivoBrAGbaU5Io0qPnPHaWCUYhmSZeLUMd2D8SQFOJ8V
	 Xu6EltgNYejoDE3K1YWhOBeYc7HJ/fAzO89xx6V/J0PILdKnwUPGLAkoEsrpxSM5g8M91
	 oLWB+M33zIuFE/U2qvIhrd6vcqeVBqEbQEhFB0261iqacjds8L6b+RyeLNztS8/TjNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFphxdzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705D7606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFphxdzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA671F0092B;
	Fri, 11 Dec 2026 02:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957068;
	bh=IICnuUglare6umeR+wen3OaMU3acuzVw8e7y2WcfxQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFphxdzj2plxAog0NbgzFjBzDcZO5uQzi4Cxbxs/xZJf6ZnBZXerArXwtJLuVoo7h
	 iXi8al5u5zwhqLs6vGBv7g6K40xd+bBj/zAEjZGc+LLQh5SZJJIhh1pJ8jMnl/BdXO
	 NVbMNb8+PuJosztIN2nf869RoUHPTXSwYk1Y0mNEP53TlG5Pn7Tt2mbBHRu/PWAFIi
	 dIuHNkWRW7wI3K+yidrtEOMPO9BcQcdI7le1cWqLkXI8D370GAxgMVZklRY18Z39zk
	 UVoKHbxGv4FgDR+mQ+1hk6vkpwHIp8Ij12Rb0P6XmIWsoEgkAaiKLDc1oeUbSQjEee
	 pqT7F7P82/mFA==
Message-ID: <sashiko-outbox-262399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/11] perf build: Avoid pmu-events copies and
 improve build parallelism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
References: <20261211022943.4144106-1-irogers@google.com>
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
Date: Fri, 11 Dec 2026 02:44:27 +0000

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211022943.4144=
106-1-irogers@google.com
