Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402811;
	b=rqdfPKyYeVTqYydEBPVSzxQdhSLGFJxMXvYM55E14RjrLc0qHpxbB94vxUyFxeLmjl4N
	 dJ88COv8tBbZAjTf61ydBbNR8Wm6uc4ep5sokauEGZWwhR+JiUJdww1pG0bJ4SNf8V2xq
	 M5NdA8WSG5vIU9kDXB7be/gsj1stKI5jigcBYh65trgCsK2lxBuDMTaFhekxBWS91/VtE
	 Z936wkK1QRzSpGjswIH3G8Kq3/re9c47ep1TNps1ZJlit41Oa1io0mW/BmhniF42+EY2E
	 ye4jwHxM54IpIa4t0hzAOcxv5sbDUAKQp+/3ap0crua8Bthb/cGbmJakYxpisbLU8Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mop2SBebLmLkfCsEWZu1IYhf76XaNubBO3Y+QSPaczw=;
	b=D7FeqHsBlZsJ3cMdfqq8Qspq0zxXk8Y8Yt+9ek58ZDeAhAq1nh1tGyGoUqkTQFVRX3Jj
	 KLYlsiWexOrNa3zWVZ0ncydoghoOEzdZqZ0L/PS0wBRdx68ic9wK4/PLsMBUNUw9sFHsY
	 ltg0Jnub8u/YEau8oWT4uuwZF6WqF0WTBze3FU+mhVo1nhr/Td+N+uSb3hwJUxWF9i6FP
	 FzcSwNCZhMiqjib0S8IZ8K1sB+Ui1XktAN+P3Akr/WRJBep0eEHIasRtc/s395RsYL2A8
	 Y25BjQWl+1Z5kGafhXETJXi0NtSnJM+S38/662ie29AbPnPFbs3islFO9lUm+HGBlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgKFyCFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989CD606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgKFyCFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF0D1F00936;
	Wed, 16 Dec 2026 06:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402811;
	bh=Mop2SBebLmLkfCsEWZu1IYhf76XaNubBO3Y+QSPaczw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgKFyCFPXqoirZmqYLPFxYi8InY47zZBIYW/scPCImK1I6rY0kYdZnQLIMGSCsySl
	 IEvUBtjcnW27cJMXq+Q/yOseF+g+EDapegX/aU5gpUfaJf3e3GFCOv8pDpRych8vIW
	 rNCva9q4/WuGE+tV/Z8tDSZAxecslFDx0zMqoPzWwTEwxq7eMxaHgSH6YCPyEBCeea
	 5dQD5NXfCY/pJaBWITf4q62uJCYRTpxqDRdzN21RPMBt1kuN4Xp4hv/diMxCtD2g/6
	 X/XFtYTEXKYKxsKJQ2SYOEu+qBeMTg1gn8iCHoCtqpmD/D1cLGddsPvnI4sRjNXCsO
	 LFv/t3SZYhVEQ==
Message-ID: <sashiko-outbox-272316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/29] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 06:33:30 +0000

Sashiko has finished reviewing this 29-patch series:

- Patches 1-21, 23-26, 28, and 29: no issues found.
- Patch 22 ("perf dso: Do not mark permanent error on EMFILE"): 1
  potential issue (1 Low)
- Patch 27 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  4 potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 22 and
27.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216060030.1035=
826-1-namhyung@kernel.org
