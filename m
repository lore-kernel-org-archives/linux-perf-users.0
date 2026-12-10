Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890689;
	b=1DsO8thEu60iunmJ77qERmcERWgnvegfrVM0xzdktKS94D2RnQ6iKu+ja+BSee8hi7DN
	 Tn7W2iRy6AScgQoThSNv0LafiYbpFXZAwTtbiQrmEu83owHNrtqEliwrQiiGrWkL/jXYh
	 FDTNbCBfgGfiihrKmMz0JqtURGTQl/GzR+YFisiXlhgY51PhIa53JxLSmCj6OidQDfyBI
	 /aCtS8NXZTmtATzqtNgbfpA1B6rKuPDSKESVPXGyl+3zfyAD8M+VKAVI1GBmaC5Xy2AIJ
	 mIirpDX15jGmXGe/GU1y9Kv21fiXJYJdv19chw5TgWz76QGJesWHTJw7PUOZLA/uIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q0nu/gVI/mjWBCV2lHEe3fGwsvRHrabdUmYK3Hetk40=;
	b=x1RITBYPDQRV+fAQI6/JKZhwDWh1/RbCtw+nddGsso7QTkmxtc7ulOt1+/0vaXFZGd/u
	 2TSJOukpxPgFQpSSaH7tOsPVpVY0sqYpf46mneJZKyQBLgXqkViN7Z3f/tLZE5h+7Qf53
	 ay9pQnK84/MYTv6tueY49isIfo/uTxyGfZYiR/4QHcaWpJFjDjFIZeNXSUuFK3RRXteX7
	 I+qz0pSyStXAKkZh93zIZjf0EFRq5n/N6ovLFQZm0kMwkfXVeFbD3MZCCnevznqGhoLil
	 wZbuHcoSblx+eo1hK5SIQV/DiYFaml/yeet9NlcTWYtj3mq5c+nmLQi4mKY14OrgMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJV4NndW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9BE606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJV4NndW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93FE1F00A11;
	Thu, 10 Dec 2026 08:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890688;
	bh=q0nu/gVI/mjWBCV2lHEe3fGwsvRHrabdUmYK3Hetk40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJV4NndWKvBcrWaYTa89Y6FAGsgQZM+5EHMO20yrQ3eKGhm0+dr4rfoD8wpK4wWaR
	 uGZtgfgicBmSpScXiDzajhuS1I/ZD3CBnJzzLEx0K+3yXybM1f3CBbp78mA+W6jzCs
	 /F5nfVLXMPQ0S5SwjcZi255KKkZ6DmU73Iivmx977Ypx4oWfMNyT1Dwtm/PKN3yds2
	 DI9OczvJy57Z22X7iO2Vl4w9Se4O1nd8RsSaflCV8G6cARk0Lp6PZgMwfUpjSQ1uEw
	 VQeUsirrGSVqpcOY2CPPtq288CP+xISijh5XguxfpsNFNgiBZ5RCMNAGB8P8b3eArf
	 IITKCH3mRbhpw==
Message-ID: <sashiko-outbox-260511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:18:08 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 2, 4-10, 12-17, 19, 20, 22, 23, 25, and 26: no issues found.
- Patch 1 ("perf dso: Add lockless fast path in dso__find_binary..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("perf dso: Save errno before pr_debug() in do_open()"): 1
  potential issue (1 Low)
- Patch 11 ("perf dso: Maintain separate fd and cache per binary..."): 2
  potential issues (2 Low)
- Patch 18 ("perf dso: Reuse resolved binary_type in unwind and i..."):
  1 potential issue (1 Low)
- Patch 21 ("perf dso: Order dso__lock() before dso__data_open_lock"): 5
  potential issues (2 Medium, 3 Low)
- Patch 24 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3, 11,
18, 21, and 24.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org
