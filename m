Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704810;
	b=1/K1ntuvZ0PBmysKbe+3EGq8TT3ZiI1yOqPtrEiL2dLnS9FiX0C73rb3Ak3uz8Aj9BuL
	 n3KuFyV3dIJsneD/mx9unLZEQRNjhBkU26V8QfFrb3i0Yusz4UM87nq8cbk35XK8LyDCz
	 ganc8tAsa5Sx5brRUA0MK50xi8emrxauwoaMmoIAlfezmO6GTl+qMWQU1Q3W1OkjkH2P2
	 vbQdi875PZbdpbwfFz8YIO2iy8BSmkCHI8AX3znzQalCLBLr7Enl0buuvAJGknjWxJ6bL
	 MVeevu6hPml+9FwixBGgez+lEosf6T/sgsbrYCCE4avBMTppNVosAtxypxJywdDPU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Oe9IDmfBmiw+5aj3GcFWKCHupklIIGHXiaTn111gg0=;
	b=Id/92pApPSQb/5ngckF2gP6HbcO7Q6/czidH9Sen4bta3D+J57OcZ2c/dpBwMIysnmUW
	 KfaLuncr7aJfiLHUxejPw0XLLBsft5uTxmAUJlrTcBFLBMPh0/o8A0e2WCPlqI6b6i38h
	 C3ktktI6buRye5yehmazVDo5J7BoRxBBgQ0AOg4lU+n+wziZA2vU4rDhIXuONBsPKv37u
	 t5ydb6t1MTkQVrq93A2bjQm7E1FpNUTIDNmiClwvc8+sNjZpcWqUJ/F1LT5I+k6Dz3w6m
	 iVqh2G8lukAUOvu3HLZvCDQKQhTDxmANELrxQisEfkAxYOGtpfdjqLQOT2QtqKfh0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuoia0It;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ABE606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 04:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuoia0It
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8901F00936;
	Tue,  8 Dec 2026 04:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704810;
	bh=3Oe9IDmfBmiw+5aj3GcFWKCHupklIIGHXiaTn111gg0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xuoia0ItF2KPGr/izKexg/fVfM9viBizazCpgbbke9hyKnQnDjZKipIi65uPnL0vH
	 SO3cl1V6zmLRpfvDkTcIA/xsQAjqCIY7+Fqk0vuLtU9gt5BVpwbrMOjC1aMG0vNKJk
	 7Le8YYju9KlGA2yo/TMYtQ0RowJdiRCKfXzAgm+Jnh3FoSHSM0Rc9jUzV4bkJJipqJ
	 FJPeH+IfCdcFOBdPh5tXj3G9dqsjydML6YjC1umPXJd2SDh8UX1u04U8ixVy8FggmT
	 03KijMmh49iD4iMi9WFRxIvjCoJkXBAcA0J8at7AGJDHmgMbAJ2jQJzwToRKIE4m3F
	 1hBntcjTrI+UA==
Message-ID: <sashiko-outbox-255756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261208042054.31225-1-acme@kernel.org>
References: <20261208042054.31225-1-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 04:40:09 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("perf annotate-data: Skip the standalone lock prefix..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208042054.3122=
5-1-acme@kernel.org
