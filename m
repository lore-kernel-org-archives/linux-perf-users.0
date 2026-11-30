Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998893;
	b=FxDfusifQ0VSdUftQz6N+Frj/xPo1joavqtUcySMxfSFy6iLtKPGR0xr5AR+Z/DAmw2h
	 022T/fDwaBThayvXcS0GSWKZKrdatPduhe0CJ/wLQXnAUnrEQ53o4mtE164pAO1d9eRCB
	 ZH3zQkADdU3X/0ulq4aJRQw6irCFesV6pbRciIofHHmnSr2bi4BSSHSVjW1/6eO/rmEcZ
	 5AHW6/NUi8w2oRuVcOO5U0UQe8zTCzXNNNArVAGtXM08nzKEjxejOBmRaGL+64X9GFYXE
	 Grbp7mz1I/sumFUyjiM56TpzlWeL6Lxu6HBxMLjgQ1qSHbOhUOL6TZUanHK7yr6zPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=P0HHFSLBsWzOHrB+QFkG8AU3OO0Ktl0kpWqaEJYFAZU=;
	b=1YpA/sjLXPUJtQ48PVV9uiHhxA/4xSyRq3khH/r3vujr8mJ67bmitQqN2R/+/JE2TE4P
	 Sfhwqh31foqPbOwSnkmOeHwzwUQ0yxIMujb72hMY9PJCBRRfTt1ImkBP1xa0x+3700kya
	 IxOF0GB9dTRMI8tDDKfW98qjyTe/EvlOUPry5U2SuTTAVQoOff30tsM1ukux40Q4naU/m
	 GwAfEknYchLVTP11SACOpdeB4Mr9cQukjxyuiN0sadkSfSshq7MhTfuK6+PoYlfLnxuhN
	 SIgFGbLWvirvO3OacHAkl0ZaQDRVKM8k6P2LWWgKh7g+lPwe8PRAtKr9fE7IGFo5Uvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV1VRAFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDE5606A325
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV1VRAFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37531F00896;
	Mon, 30 Nov 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998893;
	bh=P0HHFSLBsWzOHrB+QFkG8AU3OO0Ktl0kpWqaEJYFAZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mV1VRAFxOEnFk4vp5AyYCM0SiI4dC4AzC+pEK1FibWYeBzmahpRGdXfkQfjdbezPv
	 zSiabTXhHTvu2h58G1gt7D04f0xRjNLotrugBf0iFIksmCydspBCq0+NwEp9P2wQnU
	 dVYHeK7aFNd4yhe23XHEOOkNaytn3wE2pgr/xqKu+sEavfKHWrmzNRJ+e99nKRhU3N
	 6HI3BW9lnAtCScFCyh19c/sdQ+a6PTQoxzRMKy0e3BH7VrE7xNptVUMCgZCRUulFkV
	 4QVbDqhoEHrf0laskE4f/yu8g5fwov8MpHb2al+Q/01HWDDFCsxfbbOo+A3dodpAm6
	 gBo0BaM65BHyg==
Message-ID: <sashiko-outbox-240171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/11] perf tools: Enhance namespace and chroot
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130002045.1964237-1-namhyung@kernel.org>
References: <20261130002045.1964237-1-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 00:34:52 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130002045.1964=
237-1-namhyung@kernel.org
