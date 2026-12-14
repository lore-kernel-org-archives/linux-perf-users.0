Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275275;
	b=PTeaezY9lYeNC31NYiz1azWWuwHdBKbZ73c2dKgw3td5nkah8ryWq0QbdyauVVtvvXos
	 ug0mk0fG5WwOsd77TE9ndJXthPcmIZRB7iZG+ffIBek1BEKpDWaCId8Fhtjbn79/TFe03
	 t7eUYYzcR01Q5Pn+TPZ7Wg14xDXtzoPJoNYOAScpAB2XR1AjTiOkkt/PQ274BQEzXhynz
	 aUhtI89nGVJ+wnwtVY/OnTtQDqrHhoYa1efH8vGN9mkDEsjXV4OuwOctg0A6tay1DYeYZ
	 n07Kgtf/bQRoePDxRM0oNcaCsAbhVs/9tO+9YN7r8PPoC3CLsJKHpftToDYS2mPym9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jjJwxuAYWTvzoU9WB7KL7KduHhaEia0DZrGPe0LWUhg=;
	b=qdjMwin9S65/y0ED4soYvI1VkDeiTmYE3vkFOEx+TURy9hHt3JErXISiqO5NlRLZ+Zkt
	 bkYXl9WCeEBufEFrQ35+Yupu3cM19j/SQWMUgbzsX0e/n1Xa7pW/kR10fPDzMULmGZ86g
	 Yv2s1ypEWd20Jy/P2H/ZWZOtA7faKRORzZ6oXjBFoTzmlC1MGIrSCaZo/UhoIJmG5OCwn
	 X8F1+O1owSsyB99yf2Pphc3NBfe/Ysqm250rOFXwRzhIv3vOqWSvuInF7Qn55dAEz6vPo
	 h20je2wLv0E2khcjxfKK51wUhHMD00AYo8geGaNfohDiixjXg95yIzEOS/BD+X9/gjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLviw9AS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA26A606A31D;
	Mon, 14 Dec 2026 19:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLviw9AS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367D41F01565;
	Mon, 14 Dec 2026 19:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275275;
	bh=jjJwxuAYWTvzoU9WB7KL7KduHhaEia0DZrGPe0LWUhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLviw9ASVBu+ZAdsyHlpsqZIl1RwTr9KmsCVS8M7K1ZFXGJkrz7mKmFG315bZ34ok
	 8SWvh/39uCIaJzp6elVb1KBYBXBnk988VCFxnT/WRKu+aGvoFHo4SKVPT4eGC/tlCE
	 ehMmIJ8fRz5ccKTDeQWb9hnm9ZkyJdsZpYPcdoJETXUs/hFXF4XxU4mIBkS0B/vdFj
	 mruEg8NZguJthNe3cy4ia6F6cUStv67vVgNiafe9zq8+pxRAvinzLX+5g2kDgNa00Y
	 1E1ByEjkfhspajCbULx/Kqr70kiyZV6xQIBKv2tR08nm8NSR4mfaJtoEh8Y8wCYQFB
	 VqDqmImJoShFg==
Message-ID: <sashiko-outbox-269325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ARM: dts: broadcom: bcm2711: Add AXI PMU node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214190113.793840-3-irogers@google.com>
References: <20261214190113.793840-1-irogers@google.com>
 <20261214190113.793840-3-irogers@google.com>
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
Date: Mon, 14 Dec 2026 19:07:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: bcm2711: undocumented brcm,bcm2711-axiperf
  compatible string
--

commit 3d267127d46fd650a72f182ad03b7e08773c7996
Author: Ian Rogers <irogers@google.com>

ARM: dts: broadcom: bcm2711: Add AXI PMU node

This commit adds the axiperf PMU node to bcm2711.dtsi for the System AXI
and VideoCore VPU AXI performance monitors.

> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/=
broadcom/bcm2711.dtsi
> index 5e3b4bb393967..f3111e562fa65 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> @@ -106,6 +106,12 @@ dma: dma-controller@7e007000 {
>  			brcm,dma-channel-mask =3D <0x07f5>;
>  		};
> =20
> +		axiperf: pmu@7e009800 {
> +			compatible =3D "brcm,bcm2711-axiperf";
> +			reg =3D <0x7e009800 0x100>,
> +			      <0x7ee00000 0x100>;
> +		};

[Severity: Medium]
Is there a DT binding schema for brcm,bcm2711-axiperf?  No binding under
Documentation/devicetree/bindings/ documents this compatible string, which
causes make dtbs_check to fail schema validation on BCM2711 DTBs and leaves
the node ABI (such as the two unnamed register ranges) unspecified.

Per Documentation/devicetree/bindings/submitting-patches.rst, compatible
strings used in a DTS file must be documented in a binding schema first,
even if no driver matches them yet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214190113.7938=
40-1-irogers@google.com?part=3D2
