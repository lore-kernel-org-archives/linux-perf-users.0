Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105097;
	b=fVOH2u/MHKlViFhWbKTOEbQ7WPnLpLpz3NUDLOei1AQ4iAdqAdMzlXZVC04NY+iytRcE
	 Ga1MAynmxiyDF1d0EFFceSinisDQF3NK1pFTNhmah6wY93sHg2kfjjkGgaMSdjyO62VgI
	 IYbtKxsIvzIY31voT1L48c0IaYiwxNaFCL90MuItrTjr4rBe2/7470DwmWORkOk2Rky2k
	 vcayk5hz0tT6HjFpL0M4wOIa/19muJr5D8EY0L35f/OA+z1r0p08BuyBAU706b/dzJLL/
	 a+ZNz6LGNbX1jQLB0T8rFM0sG1WVAOgxDZHNqnS9o6c6BrnYu7GeCHijuUkjjaMqcKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gLXbf86gaZs+5m6DeOsoGZZMElJp1Wp8jKJbGM2oGyc=;
	b=vVOn4fTvwBTzz4RzXHygMYleP1p1fn0njRLWOU5Z6idmqUQ0YixYW9ImQlHNsx006LmG
	 xCaR3AvEMZNr03QZRr9JZT65Dtj8Y831GHYIksEjap+4SfQ9dMrOiOfEEXB9jyF1U8BCc
	 w6vupCy2+TtOBYGulEzM7b3hnbSXEZNVs3XP3wo+bBuHm2RXO5wV3BV5T7UggtPV9+BjF
	 eOIlUZRdlNd9VcE3/s1WMa612CX1IjP4YsxNbFkh2Nb6dFq+PAEtY30bUzwqKSyaA6BXK
	 lV0MAfZZB0O3CVBWx23oQWUEV01BSQ/OCGxwoWZ0yxAMlerV98HWSybsxw5viUqqz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpHU2UVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F8C606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 06:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpHU2UVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1AA1F00893;
	Tue,  1 Dec 2026 06:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796105096;
	bh=gLXbf86gaZs+5m6DeOsoGZZMElJp1Wp8jKJbGM2oGyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TpHU2UVo5DkgXRsOej/iZbCtDKsLhdulycYiywpBzaR4Xsp0T/XUJCSPs5BTCmWqd
	 pCRF9Y6o23+2wcL27oLAYqc9ioF06epSTk+T8wYc4ucoZAyFrsVtu81xULiHBdcyWi
	 yC/J8Pc4dwbUijeXWshUVuO8Fc0eOgn/SiBV8dmPo9eND5k14rDTvfbtjsxdtm5FkA
	 Nb98QLIBkur+Vzplr08/tOLlGEDzsgYOykxmnnZ2jz8bN6eTAohcVcSVn2GSkutLp/
	 4Cw6H6JPE7F96d2i2nICxEqkeG8xcas24G1q2h5bi00CluD93X4Y7kwn3TuIN4Lb6z
	 gwPR9VtCyunAg==
Message-ID: <sashiko-outbox-242672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: imx9_perf: correct event IDs for counters 9 and
 10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
References: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:04:56 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> From: Xu Yang <xu.yang_2@nxp.com>
>=20
> The event IDs of several events for counters 9 and 10 were derived from
> an earlier RM revision that contained incorrect values.
>=20
> Update the driver to use the corrected event IDs from the latest RM.
>=20
>  - eddrtq_pmon_ld_wrq1
>  - eddrtq_pmon_3_4_full
>  - eddrtq_pmon_misc_mrk
>  - eddrtq_pmon_ld_rdq0
>=20
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 So=
C DDRC PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201060723.1610=
435-1-xu.yang_2@oss.nxp.com?part=3D1
