Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732701;
	b=lxxSH3F9ELBkLhLMWt18z/myiG0JQEeDcoizGpjICU3vRC7vQhZhHsh0G5qnBWbv9d6g
	 ED6G445AMpTxnTvXK8C154tP/+P5PXNCrF/WwhB0wtPS6T6ASfKJSBXj3DKqXZZRG1iCO
	 3Vuf991H9dhoVckJZFBP0RgGkkxfr11VkI898zQVIKGpTx9AZvA0YPFJTrfyx1jerhcTI
	 /WYo48qvU39V6ZreH0wVSi7GXItQ1ph1bIhBesJDKDB6p4oEXzWjn8vh0E7uGHP46QjRU
	 v9ibqcs76XW/Ir3OPW0FR1eEBh7Yy2yuSYzFdLNygeQ5/K+X+n5NvQpMssUzd2dgESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ev0K/PnpoAsI6Qlyx2ffzGnLXwd7qonPSrCfFwfZsy8=;
	b=UTsxZUYeXDVesgjZRZrxb1kSm9EgFzJJ6lwpSVeRloSp43MU1dreDxy2Wk5rCuDY1e3n
	 C7TRngDF7Cr9Dn3f/LF2sfD0YLFG+fih1ZqoFWXbXARppB6iqVVV6X9qDPHPP+snlf1b8
	 DrVLFrROU0Hf8tZUhj9+Jo5llztpX+JCOEj4hCd6egxO0NIa/eobL2uDl7XnAWLEWKDTg
	 OhzJ88En3JPEoA0jwMGz6WbKWnCbV4TxX5TQO+1eOebrWmcXnZbbFPSc3mf37Zr1Zmt5N
	 Pr0gKIC9Gr/ovvcex2UBSeFmo6THGT5RpK+FCSgTab4WkoMN10QO2xDXA9fzKki3jzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f4E/9yg8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB83606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 15:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4E/9yg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561CD1F000C4;
	Thu, 31 Dec 2026 15:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732700;
	bh=ev0K/PnpoAsI6Qlyx2ffzGnLXwd7qonPSrCfFwfZsy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f4E/9yg8i07AWy5RUdxD1/4Q96uZPAsDJkhKeASfbbObDHet0g3EOubWPO1vJ/WY2
	 6Zik22n1maohvBPHymDeGMfJu8H344OD0hAHBI1XA3LV2tBV4cxIbZ76YraYscaB8W
	 AmK6JQn2twypkOePJIjyBqv3ZPxGkCs1mAP3UGD1cQrNft9fldkr4KtyfTJwVfu1W9
	 LahPV3cpfeB9NrTTXPLCdMtqOwDXkjqj9+o3TnP6RT1uoEyhyvu3bACl5mJOLLbB3a
	 uCueA3zmOKLECO/q0s+dTBktVhMo8mYtLJCf/twV3dAMepq4BKz0fL4N+nujZqLKPf
	 N47xFAP/N6LDg==
Message-ID: <sashiko-outbox-294084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/x86/core: Replace snprintf() to sysfs_emit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jules Irenge" <jbi.octave@gmail.com>
Cc: linux-perf-users@vger.kernel.org, x86@kernel.org
In-Reply-To: <azZ58R0BpO0bAAg4@osgroupL.lan>
References: <azZ58R0BpO0bAAg4@osgroupL.lan>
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
Date: Thu, 31 Dec 2026 15:58:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86: incomplete sysfs_emit() conversion in
  arch/x86/events/core.c
--

commit 40a9a88ab4c4f474bd7b7d77c34096c5543ffab3
Author: Jules Irenge <jbi.octave@gmail.com>

perf/x86/core: Replace snprintf() to sysfs_emit()

This commit converts max_precise_show() in arch/x86/events/core.c from
snprintf() to sysfs_emit() to address the device_attr_show Coccinelle
warning.

> diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> index 8b3ea0adb9655..cd99a2f1f5424 100644
> --- a/arch/x86/events/core.c
> +++ b/arch/x86/events/core.c
> @@ -2727,7 +2727,7 @@ static ssize_t max_precise_show(struct device *cdev,
>  {
>  	struct pmu *pmu =3D dev_get_drvdata(cdev);
>
> -	return snprintf(buf, PAGE_SIZE, "%d\n", x86_pmu_max_precise(pmu));
> +	return sysfs_emit(buf, "%d\n", x86_pmu_max_precise(pmu));
>  }
>
>  static DEVICE_ATTR_RO(max_precise);

[Severity: Low]
Should this conversion also cover the other device_attribute show()
callbacks in arch/x86/events/core.c that trigger the same
device_attr_show.cocci warning?

get_attr_rdpmc() returns snprintf(buf, 40, "%d\n", x86_pmu.attr_rdpmc)
and can be converted directly to sysfs_emit().

events_hybrid_sysfs_show() returns
snprintf(page, next_str - str + 1, "%s", str), which uses the length
bound to truncate at ';' and would need precision formatting such as
sysfs_emit(page, "%.*s", (int)(next_str - str), str).

events_sysfs_show(), events_ht_sysfs_show(), and the other returns in
events_hybrid_sysfs_show() also still use sprintf().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/azZ58R0BpO0bAAg4@os=
groupL.lan?part=3D1
