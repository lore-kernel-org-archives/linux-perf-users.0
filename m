Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521392;
	b=dgNBiMQ2+fwkwLN548vHgO/rjp/ygjYM2h5Gd8YR42cDcZaWNnZr+COOsTeYketoAieH
	 WMD09URznXpyjRGz9QJ2h48nipd2O3eXQ6THl2PifUiELrqSshyAwamiP54tXjL3jl4Bi
	 4b993gTZdvhhx2R64ALFcRGdztwGMQiMQ/uYYlAnrsj01jYHEnQjjkcjzMdBhEVcGlJHU
	 xHoHJsxUVigpLNhE7Hn2E68BSZe76ZWdF1WaBAlCVqdzQ6p3aopQgtwbHwL7WwcFeT2eO
	 T27Trw+d3x1a1mAV+m4F8DZBVZWSlmW7dADaXuwE49UdeYIpzl9wHyxcjWXh8oi+kgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VCrr7CfI/qvjalY4qR+wde3m5V5gSsgORr15+8QPxcQ=;
	b=Kr6Fjz/Q1uDCHcaU6MWahQyuZFp8F0vK1d4gubMHL1GBTWFRZwfEqCITJy0P9yKJq5i9
	 lMXhaMVXzwa9B11ITTDLIQtueUNt5ZRRt//9fmD1zQX8ld4xBGPRPWaMIXiYRnKjIykAl
	 qJRZRDwrOqMPQ+HDTu/Oc3mqIMW8+Zqthk4XfrfPC94npmfeG74aJxhICVgMs7tCvuto3
	 WyRThoPtGNKyvLKEYVe3iBxnUjKhjsAccdiJwc/2vbw+lwR5xZApzUyzC3Q95hZlhcwY8
	 MnkF0No9yEWyaLYlOEau4MBEunwy1yMALaxmK17UR+ntxyvZJRjdnksaCQcx2YQeZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP4HkEf5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286D9606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 15:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP4HkEf5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1151F000D9;
	Thu, 17 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521391;
	bh=VCrr7CfI/qvjalY4qR+wde3m5V5gSsgORr15+8QPxcQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DP4HkEf5LuDTv+YWnULUpYxcf1F8CcQzqSfOOxHQfBKyK30ZA9b1Q4pffkfENNUtG
	 9qgIwJfy3r8kq6MAl7V7hCxv9PW0I8iJiROKu8EeBdm4uqTSgOnZARAPviLxfOqK2t
	 EepaEzUHZ6H/rVWu548EpHnK05vNc62pPNQ46WLwYJn/ExmVAvX7hSia167gOaJF34
	 RHJdC2qFI2vcCWAjv+ifCekPa9RfvYnqHwDwZsorLrbBXRpnP40CkhL1zUBsivkde4
	 HzAAuVRT4J/o05Rke8VzuD4Jj67dcV6x8U+ULARpYu8cO4OYLPc9CD5ZztGEkKeDyP
	 FcI0MrxtPzTtA==
Message-ID: <sashiko-outbox-275573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v30 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217150919.51959-1-takano32@gmail.com>
References: <20261217100702.3502292-1-takano32@gmail.com>
 <20261217150919.51959-1-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 15:29:51 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("perf stat: Refuse a group mixing tool and kernel events"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217150919.5195=
9-1-takano32@gmail.com
