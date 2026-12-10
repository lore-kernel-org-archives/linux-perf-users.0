Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891168;
	b=CPpf7Q1DvIkz58MqjR6rI/pX9x3qQuaVejecbUTCIFDdsiKNMkZUWMWMzWNSkXv2srHB
	 UjQYN6gDWY8GuzyIyTpLuQOwvw0PqzSqEYpmbel03tFUyKQ0oZHHh76MSCKwVAGQSEmN1
	 DLmiTzenF2rDK9zvPw7SWjvPep8ZbONe9p+Q7KaBKLlSliIMPu8Ps03HqYGzSwSHTCwuc
	 I5wEdJKtR5B10G7HpBXbSIsUZ30zM+O/0hadyaSlHpcvNIdY6MOiN2RWNSPam7BInEbM0
	 BHYoaRAXDa2eoENBA8MOEcvdMC5rvgSH0ZtBRJJ0W0EWrQzpUNLZ4Gw7gRsN4a29b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GaN5M48NCIeSzkTnNuuK7UMuEiUfQ9sYN7i38G0RHl4=;
	b=NqsDQYxVY5tQlXwpIMK35llVfAif+Ts5RqBGAOGvYqUPnScUm3d8XlffIhSXvL9xWT3b
	 sZpwBRUYanuNWXwx40s4MoS0pCocWjan0aT8WkrGh5RPBXhRoeni9TzQCyWkGVjW7+jMt
	 PNA4HrWVyyKc1jpI5SsWf905Blq4XBAn5Cb2GYtUuisMFGtd8iHgqOQHSfA3kv38dxm9d
	 B2d+Fe+qrIWoMYNQ5A22i2vEIJwp5OoKYMGPr3iMn0bHKbG/185gT+PKKA4xwVPhpugCM
	 OY4E/2WFiCLgPfp4S/sd9R4ryspz9/PlgtGbGkGYqg73IU1n+Wt8UwRhRTCbfiPf1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw28Owv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63597606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw28Owv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35B21F00A06;
	Thu, 10 Dec 2026 08:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891168;
	bh=GaN5M48NCIeSzkTnNuuK7UMuEiUfQ9sYN7i38G0RHl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cw28Owv+QzusN1h3MZ6cMs1UFLrN1VQP9c6hjqikW6ISUEMCosqZEWRnVqmd667AO
	 sfnagWIu8qDHSVlAI2ykSkpGMNWcJJiPTbBzOY2WqEnjcg0IprAD5uPwbvrLcE4UpZ
	 LaEtLPGrT9+NX1Hv9ormXTMuaGZjAD/DHOmKEgy3kGFjBXYZaBuobM9cenJlQQBt1J
	 63Lo4bG/s6H/B2edFXB3ivWPmWfNTDDsUCm+lF0RF9C4CM42ddph9rdaT3wYcVvAfM
	 vMeiCliu65dNgMBPexFfPdlJrDlStUGmb8dPhGgIBJ0gdwPP8qDckRADWq+p3JGu2/
	 VrmZ0LmCF4nWw==
Message-ID: <sashiko-outbox-260524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Only account newly allocated mmap buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qing Wang" <wangqing7171@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210081249.3533899-1-wangqing7171@gmail.com>
References: <20261210081249.3533899-1-wangqing7171@gmail.com>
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
Date: Thu, 10 Dec 2026 08:26:07 +0000

> Reusing the existing ring or AUX buffer must take another mapping
> reference, but it should not charge user's perf mlock account again.
> Beacause no new buffer pages are allocated and the charge is removed
> only when the last mapping reference is dropped.
>=20
> Fix this by removing the redundant accounting from the buffer reuse
> paths.
>=20
> Before commit 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()"),
> the buffer reuse paths also ran the accounting code, but user_extra
> was zero, so no pages were charged. That commit moved
> `user_extra =3D nr_pages` ahead of the reuse checks, causing those paths
> to charge the buffer again.
>=20
> Fixes: 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210081249.3533=
899-1-wangqing7171@gmail.com?part=3D1
