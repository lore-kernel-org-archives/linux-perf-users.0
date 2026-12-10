Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921001;
	b=R0iPX0P9K65XO4Rlpe4MA4XVpIJn1e2vDmMBmwzFW3ETHv43ZWxEo5VldaCiy1GlsZAO
	 9bd+imX9X+bXmOkZnw7t9FSygP7Gecp/AM7YrRgokAd8lI+ptKhD9RQ2O4srMXWJsFSxu
	 xD9XY3hJZCePvB+HrF3HyYXzMk9Z8ZWckcN2HwSj/59eh97J/yvMH4wB80mbOsK63SOkJ
	 cVdj9wq2q3wXbmCRUTMyePiUUEkIFo1KLMYO1NnGNfleO8UnZf3jrPmsrhRoXBh7DCmUq
	 Kmfd6J/g4xh4x1X4zE8qsfAOakQp9ZkHqIQyEt1kBmrgVJ9jrrw/58u7pT2CXLwFmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KTiXY4HmoGjYId1xbOFowvmYVOWxuKkDfqarBpkYdWs=;
	b=FMaUC9srillHaMMeEpNqsJjtalT65Y14oYzqChG1v7SSJsK3rBu1rXTANDFEyiUgdEZU
	 q814YcAlg1f1GmvTtJ89KYvnHdda1NdN9tkZK9kToFG5uOS9yjLBqd9bB4szPGXDs1Yqk
	 MICjGmasLrXFStYsHyr0cWy749SO3AHleiQ5hHD881swPk151s7uUTG+48OZH3QoHvX02
	 O+WgAqCmJoRbq+6rznPdkI2/bBkDypflc+u3BH3APnVCJKSNY6vKRvP19V4wtmWYph7fD
	 I+OQGKt4WTdBCgRBbCVxiCtuN9PeOezARvvrMK1QZdvkRcUsrAFtlZLG8xERIdl+i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVSrwb7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968E6606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVSrwb7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4E51F00936;
	Thu, 10 Dec 2026 16:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921001;
	bh=KTiXY4HmoGjYId1xbOFowvmYVOWxuKkDfqarBpkYdWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PVSrwb7JnkaJKZ165lN7bIOepxzrEQOLf8LihfbhAtTcWveBj4W8AwxwDpxkYF+TM
	 JD82Vcl/5aYRSCyvGoi7dc1oQhf350clzdRKcLSEnEq6gKPmChx1cSBdCA91RFP7pF
	 xn7R0hc5jLeVQAQKNaP/4c4oCcMvmy7pJnfS7qrbwGedrBmeosDOUr+3zvMo/Dt55x
	 2/Tv8Z4whbq5QsfPKRXp6irFaBGq40nBfWxOt3dMMLrinCZ/hYtPMpZUiPn0j76/+r
	 O/bislZhqq2U5ho1VG+Y1qUjvEqjQk1VSuszZfYxCKMCbCPS7dP8GRSxfi0hLqtfgy
	 pvaWYUEETmnzg==
Message-ID: <sashiko-outbox-261650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 27/35] perf cs-etm: Require OpenCSD 1.9.0
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-27-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-27-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:43:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: Makefile.config states libopencsd > 1.9.0 instead of >=3D
  1.9.0
--

commit 000dd4571047bd6b649c406df8194d6072d45d5d
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Require OpenCSD 1.9.0

This commit raises the minimum required OpenCSD library version to 1.9.0
in the feature test and updates the CORESIGHT=3D1 build error message in
tools/perf/Makefile.config.

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6e..a8e71d4230bd9 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>        endif
>      endif
>    else
> -    $(error Error: No libopencsd library found or the version is not up-=
to-date. Please install recent libopencsd to build with CORESIGHT=3D1)
> +    $(error Error: No libopencsd library found or the version is not up-=
to-date. Please install libopencsd > 1.9.0 to build with CORESIGHT=3D1)

[Severity: Low]
Should this say >=3D 1.9.0 instead of > 1.9.0?  The feature check in
tools/build/feature/test-libopencsd.c accepts 1.9.0 and prints
"OpenCSD >=3D 1.9.0 is required", so > 1.9.0 can mislead users into
thinking 1.9.0 is not sufficient.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D27
