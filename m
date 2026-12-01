Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088161;
	b=zCnQTOSAprEeJdBYIS40Wr2r9BxEBxfD0cgHUSALrroZdS+pFCrgEK/4P5K6xMWN5nOw
	 SeXFcSxeQvBWR/5GN67WojeebZFgSeffiibC22HH+xv05Iba8vuPGEehkm6Ix6nVNkLqR
	 dKPLKQrUEJS1qxOf50uuMbmj0j13A5Pm2lEqlppIjsMxISPPZiBiR9YR6xQHMEingn6Xk
	 kfeEHt+Xi/Y/67uY3op82OgS18BG9G68zw3f1idtQZdFx6oIudtjKFgBs52UUuI72YAmy
	 j1xDfelZ/1/QUaKvJBSaij7nrQtYAPlq/fzIabipZDMQUQPSacDEec6nycDHNv0+raQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WSMvLAFoCYwsWxHgN7BpPaPekHhwMAzJNmGsWrmeCtM=;
	b=jvxCkFtIGUlLp1FZbq2TsDlBQI3ZEsGGxIf8MKhI6Wan0JJz/oKf97g7CLvLbIelfs4h
	 7WVlseAUlRyRTt/6n0o4lZ9673FuNBP5jl7ikdmhfzReA+mFKI1+D4/X0yAAkcr2HWYBO
	 JEPydnWKufAAmTbA6/xgJSjncbLd/WIcKy2q8kVkzjAHYdx962Te9RBuKKWtdPSncGMip
	 VI+BG6hd78uZbTCqsFIRZSxoSaYWSIt1g4mNLr2oQffw4L0EouxWFoUtvxcW7bitnjf7H
	 ZX+Ry213rxSO0C9lN3FIX5Z8K4nPE06+YFtsUYstbU6hincpUQFDwaPpY+8V7z6CJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCrJ3bB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFE3606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 01:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCrJ3bB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6BC1F00893;
	Tue,  1 Dec 2026 01:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088161;
	bh=WSMvLAFoCYwsWxHgN7BpPaPekHhwMAzJNmGsWrmeCtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NCrJ3bB5HG7cnAfoJvrOlRtmbz9Uc9/wJMMOJDl3xCgFqZVsE/16qNodoMwjoePJb
	 f2maC8LqcbagYGHtAOLf8MArVNO6KMmIzcJ1JVfB8faRkqMcIOLpHX0iYqPLKhRkQm
	 3UkHH17qxGLxnLgoF9GPIC2EF5g9qWdQ33wYPlCvY+n91fbkcbvH9Suhe+Wy2TpxN0
	 uPrwa6odNI8l/LEn7RSFq8rhiJpj2mV7No9KYClikINvX9Qgr0nP/cRG7goZk5PS0g
	 fUjUTcGnjIl5+7h39s2yv4MMJI7vV+E8xSAXy+rIVAcJETer6/Lxg0N0sTEVMaXlTE
	 +SHElAK88gf4w==
Message-ID: <sashiko-outbox-242325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [Patch v2 00/16] perf/x86/intel: Fix multiple sampling and PEBS
 bugs (Part I)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dapeng Mi" <dapeng1.mi@linux.intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:22:37 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 16-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201003708.1806=
748-1-dapeng1.mi@linux.intel.com
