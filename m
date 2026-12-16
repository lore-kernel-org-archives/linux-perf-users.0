Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393635;
	b=0PCrgiIMaS1hs5zoJQ+tD7MYvz1Q0f+EGEF+pKfhDZ+N2rmU99g88WZAFYweFC4mdEsa
	 HHlSWLCpVmqCSSILoM1437fgcHsxQnTJKFUbQ65FTtYNsW5YdLNHzs3ygArouecf7GS1u
	 0Y7fxFp8ggdPsfNOAvQhyn45qc567+GXnM353PpzkdUfuKl7R9hU+y5YlDlOFQqLEzy4C
	 /SmiKjVgklzCryfOwPtG5jImg24Oc5EnMx7tzSTpNVXBdvzwg276NoNwAaN6tn7BUYlSp
	 WLKjkHbKhLE1kjRx1VKq7etkXzAgUaWg7NnVkK+LGgK2z79/I3DG8a04MDe8ivWNFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YfCDd8paIMI2lDGacVNI27Y5WKwAU+k1U4iSzqDuJGM=;
	b=40h3dZW6E+eypWzrFbMTJDpbfFrUAjDYTGn9dopCotC0ydSFI2Q8GDQrBoN7G3S1yJMb
	 F2oFVS9LzX06VYAvQ0XteHRVEo2QiJlwaexZhUidRJ/kBNLz5N8RLEjP039sScUbugK6b
	 daSobfBBfvkRCxy09LbaETEGydWhumsE4GPb4tlfCTEBhA1OnwvfgxggARfGBfxSV0URJ
	 XmLDAmfguNniyK2K8zj7//kDQp0x2mC6S9PzW4FOAkZGtIokJSNXUqastE+SB5ttucybr
	 5jQQat2bfO+SVf0vYlSuwDX7PyArX2zu6NJ9bf7g4HxiSHyqnYTDNB7rAG7+k7m0Ekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG8x8Vt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80725606A32F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG8x8Vt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D521F01562;
	Wed, 16 Dec 2026 04:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393635;
	bh=YfCDd8paIMI2lDGacVNI27Y5WKwAU+k1U4iSzqDuJGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iG8x8Vt9C7UGR5BlnXWsSSiA6HXMe1SNq0jB67DWBL04giSCe9aaAK2BivdIvtB4H
	 W2eamHL/sSJmime19nVabtAMPh6Gl23szcFopDSHXOGjtNm/tD0jPdEZ+A+ZYFz0zD
	 ttRGthuqoOCUB3yVLfiqRcsxT+BlsEoQaByFq217ym3mEr9j90HGJbdcWEWAcehPd9
	 csanME/eVFe0ZtkrmJ44CJ984zRsGBW06tqeSS6tb0oSl7+/WsSUlCZJSzijxNYenw
	 KQoW5ZNxVkjoIh8OkYdGfSFyssMD3kxFLbnsdoSReDhv/2+6N00bnpBxi5KFBObdle
	 Gl4l4IpxDdRmQ==
Message-ID: <sashiko-outbox-272026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SlAgS29icnluIChDcm93ZFN0cmlrZSk=?= <jp.kobryn@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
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
Date: Wed, 16 Dec 2026 04:00:34 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("uprobes: Replace dup_mmap_sem with per-file synchron..."): 7
  potential issues (2 High, 2 Medium, 3 Low)
- Patch 4 ("selftests/bpf: Test uprobes and fork() with busy mma..."):
  10 potential issues (2 Medium, 8 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216034126.7861=
15-1-jp.kobryn@linux.dev
