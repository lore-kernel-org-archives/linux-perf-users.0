Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275416;
	b=tkt+my+uKwyE5TpYGfWkn9dt/caKQldfjEweTUR4irufWjWclrfzKvDpHltYmr8qdW8T
	 v5dVbLKzcmF4D5voIY3hj3QWKzGH9Dsi4Szcr+VlQW3XsCdgpZQm+0KG0P6rRIiLaN8Ar
	 NVe673HHP9Pic6zrtUYkdD/8Zr5XWuMIdd1P6QbTf7lxIsuTwcRRFDtqGXHA/ePasUJOX
	 Pl6AZpbij4c7An3+oAGHx0NrEhfea1r4kMuPAi+EfNyz+4nSo4d4j4e0GAeHVqmG6atnY
	 t3QkGMptiVCIg/ft5LGWnKMSiePk2/Mzu8F7oB9Zv8pH4K6dl8N8QdX1OnfvU3iPZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FSeLhhgoUuROixijb/thZiTAu1/iOpYZUJwZdIxd8ho=;
	b=DdxWq9z0GlRM53kp3H2r6CRlVOL36mOmPDEQ7obhd+M8ibxGZD3nHFp6zjdxq9NqGiyM
	 57bNzRyRsJQ/2V5lx8MPXRvotomVZcm9mGVgiQCTQYVJSjQNmrA+j00mN+S69o8xOwYOK
	 ub0rMpWkzpelPMJ/drkuKtTFAKKuBYcciB3Ol49xB1rpwAxRVmUF109ApTWMHmWlTiyvN
	 TpKGdmaUv+06uz5oXkxHMgeg1eHxCqBNZGpjMVaXcqvqTaoRAKqBBcTSCVFEGUuSYV6L+
	 35v4al2uOwCWEM2Ynu1D1+wqc5FsfxTQv0fOVPqWrmOWk2i+8KoMsFODQFhRQZwN7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvl3QCp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52DC606A322;
	Mon, 14 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvl3QCp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9281F01564;
	Mon, 14 Dec 2026 19:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275416;
	bh=FSeLhhgoUuROixijb/thZiTAu1/iOpYZUJwZdIxd8ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kvl3QCp1OLkiGkgZgeAxZGnw3Nj1f3NMPrpbA/zeitTolaIiKCMXMMYJYeivL1P3G
	 Ix8AEo+lEiPIYLT6bu7SMVWEsktB0beq1VdzxLQAfBcaHalAIeiYHdGeGlrw2aLJsL
	 V1ypdBpW5ietsL+hSGtRHKsQJWd2SldxwFkrLqGIhk+2XPVgjYIoy7JavEu1KThcGf
	 AjR0q7JCCeqiVmNSqjZaY57po8hn2UfMTcSdTE9IGoFjbl2b06gg9foqaABocTEdA3
	 IkOADBurOYzjXiAc/wu02XCj97cNGWt2wSW3yxJWXglv47p4ME9/buFf8dA10hiw4x
	 6CYLi+ZKIhYkw==
Message-ID: <sashiko-outbox-269328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: broadcom: bcm2712: Add AXI PMU node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214190113.793840-4-irogers@google.com>
References: <20261214190113.793840-1-irogers@google.com>
 <20261214190113.793840-4-irogers@google.com>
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
Date: Mon, 14 Dec 2026 19:10:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: bcm2712: undocumented brcm,bcm2712-axiperf
  compatible
- [Medium] arm64: dts: bcm2712: suspect 0x7ee00000 second reg address in
  axiperf
--

commit dba439ad5b3a45c68c02a997cc74a71850fb6005
Author: Ian Rogers <irogers@google.com>

arm64: dts: broadcom: bcm2712: Add AXI PMU node

This commit adds the axiperf PMU node to bcm2712.dtsi with register ranges
for the System AXI monitor and the VideoCore VPU AXI monitor.

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/=
dts/broadcom/bcm2712.dtsi
> index edae2f3584a8d..5d3d951aefc07 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
> @@ -250,6 +250,12 @@ system_timer: timer@7c003000 {
>  			clock-frequency =3D <1000000>;
>  		};
> =20
> +		axiperf: pmu@7c012800 {
> +			compatible =3D "brcm,bcm2712-axiperf";

[Severity: Medium]
Should a DT binding schema for "brcm,bcm2712-axiperf" be added before
introducing this node?

There is no binding in Documentation/devicetree/bindings/ for
"brcm,bcm2712-axiperf", and the commit message does not reference a
separate binding submission.  As a result, make dtbs_check fails on the
BCM2712 DTBs and scripts/checkpatch.pl flags an undocumented compatible.

Adding the binding first also settles the DT ABI, including whether the
two monitors belong in one node with unnamed reg entries or need
reg-names, clocks, or interrupts.

> +			reg =3D <0x7c012800 0x100>,
> +			      <0x7ee00000 0x100>;
> +		};

[Severity: Medium]
Is 0x7ee00000 the right address for the VideoCore VPU AXI monitor on
BCM2712?

In bcm2711.dtsi, axiperf uses 0x7e009800 and 0x7ee00000 in the legacy
0x7e000000 VideoCore aperture.  On BCM2712, every other relocated
VideoCore block moved into 0x7c000000 or 0x7d000000 (including the first
axiperf window at 0x7c012800 and dvp at 0x7c700000).

That leaves 0x7ee00000 (physical 0x10_7ee00000) as the only 0x7e......
address in the BCM2712 device trees.  If the VPU AXI monitor moved too,
a driver accessing the second reg window will hit an unmapped or wrong
MMIO region and trigger an external abort or bogus register accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214190113.7938=
40-1-irogers@google.com?part=3D3
