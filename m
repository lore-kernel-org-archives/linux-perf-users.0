Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301829;
	b=4meXXOPZdF+cSlrMR4JW+7287WY8wNHALIQ5uclC2Qzyr2zT6PKtrywfrenNAXEEN3fB
	 syDUgs6WhoVgPxcH7fV0d1EDcJO3FLp3RMGbEatTFdneIfbrvZQ5dqpm9L+/Y6X8lOzVR
	 bd+vuwHIQGR30zMzbc8BHndQEbrF7OTC+2v88rh4vMDhE6YSGRCkBQB2zpw8Xm7CueB4h
	 UgGNY3QAPDT341kdE+bn67xw8xogZH0vW8OU/dB1IRWyJ5u5oUqkQRgL6Mp27nyZTycir
	 pB/3e51jpDU0wr3MUK5ggubHsZ2MCcnIBDriwhQvQUAx6YPydnkMTTpbhc6WCJLRUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eNN5JcsVV6yapQOTaItHo67GCd+JSZqT1YzGsm45Er0=;
	b=VLB0TtYLafCCE8zv1BiGXzxxneS0d+HyD35viv9tOpUnmFFd2sGUVQ7ExUPqGU4uUlzu
	 F26F2ZUW+lO1HheRoyXt4C4+aNJgEsATyoDT2WT1EB7hzcxGv7O6TgGfZ2Ra9etztdwgQ
	 LQbNZ9J7+1OQFNArfnwL3WQMHHWblcdz1DU6Ir4UHN0e4RQRWISiGJRSkWtC7LnkHlCzz
	 rsor1+lA4r8RM5VZDdikj9PdiiL+Ri6oJiWatuvQ7QuHWTXRTnqhRxsZAsykta1VxxPDX
	 OiGNnYbEIEx/YITQ2A+O1Xwf4GSrqdd9hx3nGEPTwb29S7+PcY+luJunUyvx6yrE81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAK3DwVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA147606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 02:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAK3DwVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3CF1F01564;
	Tue, 15 Dec 2026 02:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301829;
	bh=eNN5JcsVV6yapQOTaItHo67GCd+JSZqT1YzGsm45Er0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MAK3DwVFrH6AZhIYexO/PODxleaKNeFrjhnyc23fiyFuyNu2RD8ANyDAKOBlSRLsc
	 kRG3n9jd1Xb7fReJIycpCsTuJ6XTW7V1udt4qmJu/0+SqBixewBpTXk3DI/YeOGmqM
	 gQB9MFYkO05TSmuDuAW9AvFFwsbb//TduiuSWn9/QotjbDmEXhREXVWbeCjojR66I1
	 NCTiaVGW+76XW3PzPI9duwLIqinSHQMrErNzdajj9bY2290/f1JWwU+Q5wf8S4n9Q3
	 07ZvWFnVP+/sAnOIgiHuerERybK3w8YTedQDC5hQNkUIR2b7xl75TodcGpFoIzyHTK
	 nUzvRg9EHCQpw==
Message-ID: <sashiko-outbox-269830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: nvidia: Fix C2C OUT_STATUS register offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>
References: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
 <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 02:30:28 +0000

> C2C_IN_WR_REQ_CNTR is a 64-bit counter whose low and high halves are at
> 0x88c and 0x890. The current OUT_STATUS offset aliases the counter high
> half, so status reads return counter data instead of the output status.
>=20
> Set C2C_OUT_STATUS to its actual 0x894 offset. Leave the IN_WR_REQ
> counter layout and 64-bit hi-lo-hi reads unchanged.
>=20
> Qoder, an AI coding assistant, identified the register overlap and helped
> prepare and validate the fix. Besar Wicaksono confirmed the register layo=
ut
> and the original offset mistake.
>=20
> Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
>=20
> Link: https://lore.kernel.org/MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4P=
R12MB6777.namprd12.prod.outlook.com/
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022658.3011=
165-1-jiangtianfeng@linux.alibaba.com?part=3D1
