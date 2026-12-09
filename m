Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806653;
	b=dVKxitIV++YmDDhGMozhnhPKK8ffMYsjfpM/qRV5J6YtjiKxVw0q1zLloPO9zxw7FTS1
	 rqYRHl1qo98+WUBR1okLCpoCLbHDSYPSLUI50qhA1kQZSd+g1tgnueUxgYzZLncIKIb7x
	 M1g2IUnicYfeC5fdG4U/WF6P5PNEwf6qIHQZTQbgZmeZHHvpvrphNieF+tC2Z1hP6KQpT
	 1EsiJUNDI66nsnh7PmUt7fUu7/ngPtSVUoYp8Us/c6Jy5aDee/YcdxEQ5YVq+xUT7IqB6
	 7jiJivZ4IMPT30ssQIv38Km9siim3Dy5TuhmGQZdFo7GTPZZckBnsoz0GTeZddu/H9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6I0sSAGrqZlaHqeTCQqDx3TCz1JDELZXjnLWso1nxLo=;
	b=Nceqi3DJD+DdoFZACL27HYZVJ2NM6nTxVyrGAYWpFnUziWIecpblMhV5XZ0kK3Wuihrv
	 XTNbV9fNC31SLqsmw1MiRwAb7NDqdILI8WQm1ozzmC90RZt3WuzJf4RCWQNr6/cxkiXW/
	 BOzM8897sIxz4pWZywk7PUSMd9KtD3j4QV70SzWLvDHJbK0m6aU9g3LpQQ/9AiocPWQ2d
	 7ZXRW2e78YvgHpsV/rSyB8gniVZex1RMR8F40czZgPbJQEDVOky1iYOei/yzHBS1u/S9z
	 kdZ//lfy9/DeCjK4LFHMokqqv16Hcr6lHIwRf5d42m92sD1PLxdLZ7/1teyGa05YzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0MAlKZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1545606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 08:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0MAlKZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CB81F0092B;
	Wed,  9 Dec 2026 08:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806653;
	bh=6I0sSAGrqZlaHqeTCQqDx3TCz1JDELZXjnLWso1nxLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O0MAlKZRRZzyUeHtOqWQyKs1qMLjbm6FNkZzRfB/PHviSRD65zrYijLt0z2yrwfai
	 rpMgVFfekrVeyHczRgGlkX7m9vZiisAlEZ8IMjUORLh/xsXJlbxDLxzwSWsVMnIhdH
	 IURwdrQJGLM6S+XUyIPvKibPGiBfxFn1rKGZCim4l8mo1Idv7nn1zj5JvaVcIA4zHd
	 mRjv/DrY2o3kdIIL/olGcl1h76DcdW92vVu3hqWGJAAe2ykA9Pfz2xXSHBrSdoOw5F
	 ZNuXLwuKncgJJBhwkKyWAj0VBk6uN+tTtvfb7efGdfXuAe067vhaO6HmlITx/AwBCa
	 5Uy9Kf3bgVLLg==
Message-ID: <sashiko-outbox-258309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Preserve parent lost counts in inherited
 group reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qing Wang" <wangqing7171@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209075448.3467363-1-wangqing7171@gmail.com>
References: <20261209075448.3467363-1-wangqing7171@gmail.com>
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
Date: Wed, 09 Dec 2026 08:57:32 +0000

> perf_read_group() first reads the parent group's lost counts, then
> reads the inherited child group's lost counts to the same slots in
> the read buffer, overwriting the parent group's values.
>=20
> Match perf_read_one(), which reads only the parent event's lost count.
> In group reads, fill the lost fields only from the parent group's events
>=20
> Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of=
 lost samples")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209075448.3467=
363-1-wangqing7171@gmail.com?part=3D1
