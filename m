Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275276;
	b=stBUgHewBB8S+7/jtpUwwcVWP6mJ26qpMKUm4ldZ6cPDvjotIbiTOT3lXFN5IesqTM8A
	 DCQ5+kfjJ81bBTz0R1ElNeI4SN5be+X1PpFL5DYZzcWYmYUHw68HvDhjVHebssBSwHDqg
	 awokaoux9p+jKdpgKF2ltEQUrJPfW6CJNKZWyxTP8pkdUCZFGcHgKLHUmB5aya9ylSNkS
	 mS3iPtdnZ3q0nTMcqkIlmQX4pvCeD6BSNNhnUcqhIjkMtkVHK6k/zrhEoJJd6cP2lBA1s
	 aKJzO7mdAMQvLhmiH6rQrRuFV1K5862AeFY3q7utFD4TuurYECcBtBn8uRgVpHUiSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q2+CFiGAKEI5L1nFm+X2hZPlxACYkyteFHGXWJEtBSQ=;
	b=Hb9HfINAz3uuLclxZtLeG1H5rVI/aQOCKeiIANfeeqdR1nTa0BrDsuDUdtYkPAygPy0v
	 R/DwcSL1TRscZ/R/n+f6uLQ/FqaPY8yanpzvTtaejkdSLVQ/Rj7FYTJTFh6FNoHRymfFL
	 mJAm2sR3CLaAedVHJCcv7Bvd0ZUS4KYbmmepYADJK2yxkI+R5j0xn5uyeEv0OX4P0Pqim
	 K3Covit2KV1X8lDTOI2eEq86k2L50nT6aW49Oe9OUpQrx73WHu21R7aNrO7GLGjYhyE1G
	 IVOnqJJjKyqCSYwCcxuQ5tlAgMBxjRwgcKO549fGbcjictXxiS01de8HtFIjMAB7uyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTREWuhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4573D606A326;
	Mon, 14 Dec 2026 19:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTREWuhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16C01F01564;
	Mon, 14 Dec 2026 19:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275276;
	bh=q2+CFiGAKEI5L1nFm+X2hZPlxACYkyteFHGXWJEtBSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTREWuhAKSBHtiEFuenXQ2fwdMYdKmGYudWXEmAIF27gaSwexfUeyKHAEUK6KbzZy
	 so1f++4igBwxA9+8m3jvqZjYUBVhbAdIl0Z9CGwIWcBxLsi9+QmLdEjQP7K96MQCXa
	 Yzsa3j6fPi0rmAkiWX2dJIsbt1b/PTl2WaxCHTv8Jlrb92A8XSj0TpBLOLa/z84K9U
	 YK/DEbBcSK5l7wQsFWQ+oqaUL7JjoU5ef4ctXZluUC0G+JiQnAu2uF1fbL2fcsPyzS
	 qwV9kJgTzb7WgE5bj7V7wBa/ms0Eonf+wa+9kF5AeFv0WmMzygxa5CYkpXThOlwbGE
	 3C4Fdmu9p+Tng==
Message-ID: <sashiko-outbox-269326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ARM: dts: broadcom: bcm2835: Add AXI PMU node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214190113.793840-2-irogers@google.com>
References: <20261214190113.793840-1-irogers@google.com>
 <20261214190113.793840-2-irogers@google.com>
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
Date: Mon, 14 Dec 2026 19:07:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: bcm2835: undocumented compatible string
  brcm,bcm2835-axiperf
--

commit ea3cdcc13db69a3c5548e3fa396cc7ca4672ddf7
Author: Ian Rogers <irogers@google.com>

ARM: dts: broadcom: bcm2835: Add AXI PMU node

This commit adds the axiperf pmu@7e009800 node with two register ranges to
bcm2835-common.dtsi for BCM2835, BCM2836, and BCM2837 SoCs.

> diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/bo=
ot/dts/broadcom/bcm2835-common.dtsi
> index 39eea8ce10583..9976d57dfd81c 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> @@ -49,6 +49,12 @@ dma: dma-controller@7e007000 {
>  			brcm,dma-channel-mask =3D <0x7f35>;
>  		};
> =20
> +		axiperf: pmu@7e009800 {
> +			compatible =3D "brcm,bcm2835-axiperf";
> +			reg =3D <0x7e009800 0x100>,
> +			      <0x7ee08000 0x100>;
> +		};

[Severity: Medium]
Should "brcm,bcm2835-axiperf" be documented in
Documentation/devicetree/bindings/ before adding it to bcm2835-common.dtsi?

There is no binding schema for this compatible string in the tree or later
in the series.  Without one, make dtbs_check fails for BCM2835, BCM2836,
and BCM2837 DTBs, and the node's ABI (including the ordering of the two
register ranges and any expected properties) remains unreviewed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214190113.7938=
40-1-irogers@google.com?part=3D1
