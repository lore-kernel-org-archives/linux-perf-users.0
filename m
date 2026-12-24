Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080725;
	b=dX+ZLe1vA75JUBi3JdtqDsDzhfGl8iMiFU9zx64fMm6Ec3aIVAlw4OKJHfuMFZlYXJ0q
	 IelaQtWNqqD3yEv3HKjEou0lzHsB/FMflS689dbJlzXDMuvkaf5eki2QdnmA+9mWTdRlm
	 jNb6pxcYwZdGKabOniBa8NytxVPiehIUFUClO48nybKmBLqCybTgVV2z5E+By4BFseAxd
	 qlv2cs+R527Z4lNvbE4sQuSrceofQb7cL+VZMYWMYcwS+hgp4lOukpbHIzv1/oeu+Rn3A
	 WZhiRbcSAKBgsX/KwQemHFlbsciMiy6oYOpShBtNTQZ1vS3pfDDqTZJeA1YbkitoCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nb7b/4/1Bnvg6M7LxNQTDWWkSQ+LC4Y+ZxcXyo3vO74=;
	b=FYnNqkxsh9JwPCgP2pgeUBba9CMpskVBFMB4Yut9SI2aOx8FcoonuDr9vm60lETntm1G
	 CVOX9ZMO8VnYEdSTyqeiqwr/i6lOar++eNYNb8+ARxE1lcYbPOCZOwzdcb17bQMyYAVaH
	 4qyNFpIj1riClhgn9s2dzS2VnZMrjZksFtGt+hkoitlmcipNclXn/vEafrwswo++U+qK5
	 YAs0KGJIZdQbDb8R3VrCgpQpZramrCzWvVciq1FhNV83ttFpug5+JejrM/TYplSLxhjJ3
	 wmAS2HePw2bSSQDIWXWJVr/5ciliwcmPobFw5H1faDW+HAgQa4CWqgftgRv3CHVTegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfHw4NHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A72A606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 02:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfHw4NHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9081F000D9;
	Thu, 24 Dec 2026 02:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080725;
	bh=nb7b/4/1Bnvg6M7LxNQTDWWkSQ+LC4Y+ZxcXyo3vO74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfHw4NHOBdcMwbeNupieUnweTjtDksq1kVYgX8iY3y5i5x7RtJO7c7aHMoJAlmfkY
	 83dnLFZsklyqq0+W6eI8eQOSMHuoL50B7oaR8F9uhztTzU7hw5W6f7cvOwDBre0wnJ
	 fPpeneTdPmXvat26sQdOlW+6wPsZNHiyn2TL104uIm2lSoKfHfnIcQjk3e8DinGyV8
	 Ns6Fsm0KZZspiWaFbBYOcb6DF3c3j4Z9ur7yx8rR5L7BRor8Wp1PKA57syTj74t6hh
	 5i0zMVR/B1zaKUrxp+ubyjyHPKzjbSy/ZBQSTfRwuoVxnXJQfPGRSlbnNBr2nPJQei
	 DilkoKXMgrhOg==
Message-ID: <sashiko-outbox-286783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: imx9_perf: Check ida_alloc() result
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiqi Zhang" <zhiqizhangg@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224024750.33264-1-zhiqizhangg@gmail.com>
References: <20261224024750.33264-1-zhiqizhangg@gmail.com>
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
Date: Thu, 24 Dec 2026 02:52:04 +0000

> ida_alloc() returns a negative errno on failure. ddr_perf_probe()
> stores the result directly in pmu->id and keeps initializing the PMU.
>=20
> If the allocation fails, the driver can create a name such as
> "imx9_ddr-12" and try to register a PMU without owning an ID. Check
> the allocation result before assigning pmu->id and return the error
> immediately, matching the pattern used by the i.MX8 DDR PMU driver.
>=20
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 So=
C DDRC PMU driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Xu Yang <xu.yang_2@nxp.com>
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224024750.3326=
4-1-zhiqizhangg@gmail.com?part=3D1
