Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539200;
	b=JK7E6sPo4ud0Pg1gOSDqCN93wsNuruGxE/HY21RrkE8l9mftAX0Kk4MorzOGD2kTpLTM
	 QhF5mUtSDeJj1UqThVc3yh1bo2uXU2RHrvU/gbMEv7kRSmnBoXikJ39lpkVyBar4qdCON
	 7CAnIqIwBQQJVT7hf4HTweL/FaZYpxArqWuL8CvXSjrYbAucO3CIKDT5F3+PteT6ko/7p
	 1ARhDvhHl9Vrhh4LqztG9r2pbxKDABlrO3sfQNym5B5JkN4f1CYmUVfi7jKvWHqz5WCa2
	 n20Ijm5Ua9GiletnOyu9lp0pH0Deqovb9/YAw7+G+k2ulN+Y8xQMUnOB8s/vr0INqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8yqn2Nxw1IhzZWis1QlmSl6/xtTU+yiu4iQ+nLAY7vU=;
	b=Ujag3iRURWdJntHtLR4EVD7nETIBPzX3/OCLB7Jhj8npb2VFUugdVz0iZ6Gu9edOB9X6
	 wjepn4QPl1ON36s66WqEANYWh7tAGQ+rnd13odhg21tI4vKlTAk0XCCB8l6G1kO4NyiHI
	 0O3ltNu72+lJbmw5V3S44NzgjR22a3HzS3j26wie930cFLvj0AiFE+E5fGG94DfZcdoB1
	 YKh4ikwreSkHPPwF96bRgtOefSdl+7W4QqhubBu1va0MZUt7yQ6Vs3eDM0/maIy4C0zwX
	 mvyehzAB5cwPhczTzrIRmk+Uqbd2gQhMCo6be75dc8RzcKyoRpRfl8AIsRjLZAGo54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elesuHuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78180606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 20:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elesuHuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95501F000D9;
	Thu, 17 Dec 2026 20:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539200;
	bh=8yqn2Nxw1IhzZWis1QlmSl6/xtTU+yiu4iQ+nLAY7vU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=elesuHucsrBAzQ9CQImh85EcyNaoVwNZ8Xf2uYTqgY9YqIE8rkrIhp3F23WdySDCM
	 QaRJ+ukiVpXzBd9j5d6LMx7IOQje5e1TYYIanKbCxRYHUwoWbBehoQxifNAB/oTGT+
	 zD9bBtQlMXTyg376WLHkB8k7KncNJygne4uRXLKAr5wR1/qYj3WQqOKe1FkXc12MJq
	 XCTdwYeo7Rj6/yg24/rhVIcpDnRL/vPaEq6+WqVdjPFpIXl6jUeWJN69vt9650jHWL
	 uHrh+ZQO4CtLh7tQ5dd4gL96hWJQMrmAhTx2z/u8EV1lI0UA1rLwetEGvTvq6bP7qV
	 R9e3dKUSDDavg==
Message-ID: <sashiko-outbox-276181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] perf jevents: add Zen 4/5 PCIe DMA BW metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Lefkowitz" <jlefkowi@akamai.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217-b4-pcie-and-cxl-metrics-v1-1-8de65fab1d20@akamai.com>
References: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
 <20261217-b4-pcie-and-cxl-metrics-v1-1-8de65fab1d20@akamai.com>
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
Date: Thu, 17 Dec 2026 20:26:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf jevents: AmdDfPcieDma() omits socket split metrics on Zen 5
--

commit b047aecc93ad557fee2c8cdb073e28546954db40
Author: Jacob Lefkowitz <jlefkowi@akamai.com>

perf jevents: add Zen 4/5 PCIe DMA BW metrics

This commit adds PCIe DMA bandwidth metrics for AMD Zen 4 and Zen 5 to
amd_metrics.py using Data Fabric read and write beat events.

> diff --git a/tools/perf/pmu-events/amd_metrics.py b/tools/perf/pmu-events=
/amd_metrics.py
> index 42569b9153f45..b05a7ae4b1a22 100755
> --- a/tools/perf/pmu-events/amd_metrics.py
> +++ b/tools/perf/pmu-events/amd_metrics.py
> @@ -494,6 +494,115 @@ def UncoreL3():
>      ], description=3D"L3 cache breakdown per CCX")
> =20
> =20
> +def AmdDfPcieDma() -> Optional[MetricGroup]:

[ ... ]

> +    name =3D "lpm_df_pcie_socket"
> +    where =3D "over all units"
> +    socket_metrics =3D [
> +        df_metric(f"{name}_total", "read plus write", all_rd + all_wr, w=
here),
> +        df_metric(f"{name}_rd", "read", all_rd, where),
> +        df_metric(f"{name}_wr", "write", all_wr, where),
> +        df_metric(f"{name}_local", "local-socket read plus write",
> +                  all_rd_l + all_wr_l, where),
> +        df_metric(f"{name}_remote", "remote-socket read plus write",
> +                  all_rd_r + all_wr_r, where),
> +    ]
> +
> +    # upstream_dma_{read,write}_bandwidth_for_{local,remote}_socket.
> +    # These metrics exist on Zen 5 already.
> +    if _zen_model =3D=3D 4:
> +        socket_metrics +=3D df_split(name, where, all_rd_l, all_rd_r, al=
l_wr_l, all_wr_r)

[Severity: Low]
Should df_split() also be included in lpm_df_pcie_socket on Zen 5?

The upstream_dma_{read,write}_bandwidth_for_{local,remote}_socket metrics in
amdzen5/recommended.json use different names and belong only to the
data_fabric group.  Guarding df_split() with _zen_model =3D=3D 4 causes
perf stat -M lpm_df_pcie_socket_rd_local to fail on Zen 5.

It also leaves lpm_df_pcie_socket with 9 metrics on Zen 4 versus 5 on Zen 5,
unlike other lpm_* groups in amd_metrics.py that emit standardized names
alongside vendor metrics.

Calling df_split() unconditionally removes the special case and adds no ext=
ra
hardware events to lpm_df_pcie_socket on Zen 5, since
lpm_df_pcie_socket_local and lpm_df_pcie_socket_remote already collect the
same local and remote events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-pcie-an=
d-cxl-metrics-v1-0-8de65fab1d20@akamai.com?part=3D1
