Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044119;
	b=G12PHBuFSvFKW0d/LHtur45D7RY5NjM2+bCPy9EKMJluYzqOqca0s8cEddx7BfsB3wbr
	 rKXDnrgSCdD8vbRxhChgLQv0lO11BXXf/ypbXstEVDZHbntKGK3o4r9/rq/ovFT60SCN/
	 L2I93/fXJWhnbpHmPEoDS/q3heSLDRqACii8LnrcDcOCFW7orvqthUwHfg1o/3qdU7QPY
	 z0up4dV1jq0L4RNnu9XVqJyFdl7OkGSN5kvl5XzwDx8f10oCdYeJmzLrFkMShz2B9Nay4
	 dFDA3ZtRYzcbRdcA2OCzEgOFEF43C3A80Rv5+XSOt1QglX2E850p7r1PtoCUrqDnNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JLwrCDpviv3lW43GKiQEGbX3FqDtFy9HBKnAKN+GKVw=;
	b=tAsaa48kox4c3N5Lef1n72jrjlHXrPV6AsejcwLL64mAVR1g9ZV3zY5PeUWnCS4pNqBI
	 NY4qmzxVOv8UW0TW6+YZG8dYAQva4M1C0RhqUMOZqts+0oPr8TCD4deGJCaEJwOnulAGz
	 wWIFZDByPydFkiQ6DwNg27x4l8z3cBL1RinRbzvBrw7jGzitSH0xz0gblpRRE+wVf/V/t
	 5DV3cakbXH4Zymr83mY2EZVhkmMULb7geJyNDMZHOtdLT1gY4JvCesyYS1fkyTJfxwXCM
	 jZbM+PZizIn6jfrx5QZhhhfyvdUjtWDf1Fmbl0O5xZQsYGDxL6fJC98IR22/jkr9goQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrs1fklO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDE5606A31C;
	Mon, 30 Nov 2026 13:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrs1fklO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157E21F00896;
	Mon, 30 Nov 2026 13:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044119;
	bh=JLwrCDpviv3lW43GKiQEGbX3FqDtFy9HBKnAKN+GKVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hrs1fklOImAqyXGkFxURNHkZBuCA10d4y7xxGzRMjmjGdGqP/DFzQOH1WH+FGR/+d
	 C+mHuK+EpJgyrb2QEoZY6cvtQYtBDzK4bcAIOybfIgxyPKsUcC2oe1hvWPk43qvlJ4
	 GT8OBu/Rb+BjVepxyjCqUwckWEtP3rxR5L/teWolGyDXW7tIOE1Q2FmIV4/Qb/HVgb
	 a41MQ3TFI4U/eJ2C09fLW3MX+S/DyyOE8rcvvY1VWQ5T2dtkvPJJ/tceGbMYcbG/SU
	 lc+NJEaAW95+/89nXDicQRoNlg4bYsJl9fn/vELNjUjX1K9Til+Ei1LQyxjgYb/QKj
	 yqKhqIYPpVWFw==
Message-ID: <sashiko-outbox-241160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] perf: Add Arteris FlexNoC packet probe PMU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladimir Kondratiev" <vladimir.kondratiev@mobileye.com>
Cc: linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130-flexnoc-pmu-v1-3-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-3-76c1ecf6f188@mobileye.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:08:38 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf: arteris_flexnoc: filter 0 status..usermask offsets point
  to filter 1
--

commit 03ed30d92a28fb0df83cc016959b4cc197b0d59f
Author: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

perf: Add Arteris FlexNoC packet probe PMU driver

This commit adds a perf PMU driver and documentation for packet probe
statistics counters and packet filters in Arteris FlexNoC interconnects.

> diff --git a/drivers/perf/arteris_flexnoc_pmu.c b/drivers/perf/arteris_fl=
exnoc_pmu.c
> new file mode 100644
> index 0000000000000..0d2a3268079ae
> --- /dev/null
> +++ b/drivers/perf/arteris_flexnoc_pmu.c
[ ... ]
> +/*
> + * Registers of packet filter 0. The registers of filter N are 0x60 * N
> + * further, but only filter 0 is used.
> + * Mind the gap between the OPCODE (0x09c) and STATUS (0x100)
> + */
> +#define FLEXNOC_F0_ROUTEIDBASE		0x080
> +#define FLEXNOC_F0_ROUTEIDMASK		0x084
> +#define FLEXNOC_F0_ADDRBASE_LOW		0x088
> +#define FLEXNOC_F0_ADDRBASE_HIGH	0x08c
> +#define FLEXNOC_F0_WINDOWSIZE		0x090
> +#define FLEXNOC_F0_SECURITYBASE		0x094
> +#define FLEXNOC_F0_SECURITYMASK		0x098
> +#define FLEXNOC_F0_OPCODE		0x09c
> +#define  FLEXNOC_OPCODE_RD		BIT(0)
> +#define  FLEXNOC_OPCODE_WR		BIT(1)
> +#define  FLEXNOC_OPCODE_LOCK		BIT(2)
> +#define  FLEXNOC_OPCODE_URG		BIT(3)
> +#define FLEXNOC_F0_STATUS		0x100
> +#define  FLEXNOC_STATUS_REQ		BIT(0)
> +#define  FLEXNOC_STATUS_RSP		BIT(1)
> +#define FLEXNOC_F0_LENGTH		0x104
> +#define FLEXNOC_F0_URGENCY		0x108
> +#define FLEXNOC_F0_USERBASE		0x10c
> +#define FLEXNOC_F0_USERMASK		0x110
> +#define FLEXNOC_F0_USERBASE_HIGH	0x114
> +#define FLEXNOC_F0_USERMASK_HIGH	0x118

[Severity: High]
Are FLEXNOC_F0_STATUS through FLEXNOC_F0_USERMASK_HIGH at 0x0a0..0x0b8
rather than 0x100..0x118?

With a filter stride of 0x60 starting at 0x080, filter 0 spans
0x080..0x0df and filter 1 starts at 0x0e0, so 0x100..0x118 are filter 1's
STATUS through USERMASK_HIGH registers (0x0e0 + 0x20..0x38).
flexnoc_pmu_detect_filters() and flexnoc_pmu_filter_program() therefore
probe and write filter 1 while leaving filter 0's status, length, urgency,
and user mask registers at 0x0a0..0x0b8 unprogrammed, and access
unimplemented offsets on probes synthesized with a single filter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-flexnoc-pm=
u-v1-0-76c1ecf6f188@mobileye.com?part=3D3
