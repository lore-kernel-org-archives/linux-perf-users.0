Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673407;
	b=hXKP6X44SG0p3RcVSGjQBEZc067HmD43GFXIO6MW1aqVC4fMdj/T6aIwki/r1zdtwCx9
	 9s3AD0f6OQKSQ6vE/EVXa9//W5cr3CG8xPHylqmdmUZfWYeF4DOB2/QtUKyi+jOedN4rB
	 KZrjezkZn7ZdArheZrW/5kWBWFIBaWPr+3SoatYV39FCRirqgwuz0XHdfyqlKIbp3uNlQ
	 9lLDwOnwbIv0FWMjl9eesdjdyUWk2u4kdzFxx7W59/lAYA8DXijBSWJyP6v0vzEcOBF4L
	 v6wJiprMuwuQrNFVq6Py+PX1D/QzHWWTmsTdyH8coPegsj8U2PhREB90zzX6Pv87l3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nKsBLdeqWpv70FH1EZ9vBa5pge0YVliCKbArYgvP72I=;
	b=D4lqaB2+RT8jUzbKIkMT1BUgWgkIR+Y6IhRUEX0Nuy8XyW52nUbbe63LEaNYT8uDoJGb
	 bkg2V9OsCShLS4h75Pw4eNSexLCOte3Zx8/WSMWw70oenV4lXBYNVKf4R1Ibw+GJNvtlF
	 fp9pNhH4qXAVOEPhlvV54eoOC502OSl24Of3uOn0KO/YJlGNSXvG/8fjursxx1N0kV1lA
	 aLXSV5JxHGivgVJ8Ue3folWHLsHuuHFN78LS3rDYeik6jsc3VhuDkffO/C8Bz6ms531/H
	 X7MHAjRiyj4jpQwFnuJ+FI8ZdqrZ6tfSzsVNd3vSv4KRp7XHPSMyXZqCNGtdugeKLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/3yCBvg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACD6606A31C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/3yCBvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18DFE1F00936;
	Mon,  7 Dec 2026 19:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673407;
	bh=nKsBLdeqWpv70FH1EZ9vBa5pge0YVliCKbArYgvP72I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W/3yCBvgQBS6JyoYHyhAtjXK02gs4KB9x8M64/5eflXDJ0tylTunEwHokQJCeC5z2
	 fK9NiDPkRgSNnWB6HyjqFkX0whnLfmik26THhZVeyxbgAe4AchkqyOd/nqCBBtCn0i
	 akt9XxMvaO9chw7z1o7zTA0kHQaPD/C4mkXkgUTZCx1Tt4eOcwvz5LWnBqVZ5vz7I0
	 ARLQhWdwMK0IkSp4tTa3Fi+4eHwZa/gtIImS83VpuMtkTAzhVOYe6KCQkq7Uzz5fV4
	 Ne4LFFDC/5P/rqoMGf+mIOMjGeA3k+4+Jayz4MhX9JF+eDOK52Fbuzfiv3rOrBAdKf
	 /vm4u5CzpCMXg==
Message-ID: <sashiko-outbox-254952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207184316.2232-1-acme@kernel.org>
References: <20261207184316.2232-1-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:56:46 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf annotate: Pass the annotated map_symbol to the..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207184316.2232=
-1-acme@kernel.org
