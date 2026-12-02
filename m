Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206313;
	b=BYtMfF+S9tc/oxa+LoQZnMoyr+9HgkzBILbu6JP/zSKuJ6u8MVEL2hbbvhf6Wl8fUX1c
	 /jL+ugJSMlxFNAegaxiGYHG0ZVJKGQJxkdIzHGwXonwQIAL9mNUxuS4NpJHxeG/9rMjw9
	 JAxM7a3IJn+NKK41zJxqKt9ShSTORfctVdwgnJnxseT5dr3LfWvXMhDzpZpzFraIoaGRd
	 zJd1kzBycCMpJ3ObEyvO2Qs7cdowky+cQuUHzNH4SqWIQfpmKB6JYmRjbrITuJzRcq8BT
	 kgFGxcqxwRimjRLi8Omu6+iD1cLSLnrLMtlh5i9u/RnewcNYfcRCs9NKvIzLQ/WfNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=r9039+kuLmAvzNAHVMJAxB1Sgy338qQOJNzfGEJbE90=;
	b=A5U12Pqwv1iKxYpP6rfI78ZB16/xZ3fI5KRtV6DXn0YguJTKfnLkDbxmhnf4OkVZWaa/
	 YiAMqPBfxoBpWyi22+23BK2vQvvcnOmvK4YCOSSqNEllPkOc0p0xT3sqG10p29cDgO9dv
	 oJDkou/JpsjbNJ6+XXfogMP/MA3uIR4U/1S4cA0I40W0iyFwbn/ERJu/iociTYJooxWtu
	 DahXvYdWlRZ5ij+MspbcOaepFo4Fgah8p2g1snpXX1g6vtuLy5IXkVJMvZKsBrT2whC2s
	 BaLjnwbPLa43DqOHTserIcaqBWWDmb0WBsAu8ATT87gkffm4FDr62UlKJSdg12jFX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSdkfYTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8A8606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 10:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSdkfYTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE831F000C1;
	Wed,  2 Dec 2026 10:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206313;
	bh=r9039+kuLmAvzNAHVMJAxB1Sgy338qQOJNzfGEJbE90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSdkfYTNs29bZSDNKydGLyB+N1xFGW8PWV2cba5SndeDohhBNMxJxtiY5qq9e9TRx
	 WMa8kTugtNOP5uFwJ/oZExv0pPjHnVtjoceskUndIQlyQvI8DkNbrTYbzvPqYnt71C
	 s79+aEbXsVaXB1bVqh+RhH7TDC5ONQ/CTGxACkItat3+YoeDOFk/+qoJQ6YMmmVgjn
	 OzerWghQ2B8NXnRwt3RelK1Hvbt0lrLHZCtymuUdEYsglNdH+6/qodXm7ZZmVQf+Up
	 Vo7C+XhchlGJRiSxEZu4dogyEBS1OcnhIaRibz8jMyaLZcblHGRM9lVA8tt5qt+TwE
	 fsYqokQRUjCsA==
Message-ID: <sashiko-outbox-245397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9
 and 10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
References: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:11:52 +0000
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
> Update the driver to use the corrected event IDs from the latest i.MX93
> and i.MX95 RM Rev 7.0.
>=20
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 So=
C DDRC PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202101309.3362=
388-1-xu.yang_2@oss.nxp.com?part=3D1
