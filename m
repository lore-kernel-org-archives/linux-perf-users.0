Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347536;
	b=kRQOV255eY/t3/lJm2fbx+di592SjQuPMRi71vezWISAWKkSPH173TGDB2+wptXiFNtj
	 oaSOLaTA5ktBliagYja3rUzGk47l7ppyzJqxmFZyIZRjFB6XFxf2Iqz8pLdmZClZ0EjGR
	 x0IbUuVZvrl8mK2//FaXy30VIOkpCmbfQURu62PVnecp7LUd27ZDIVdx7L8L5mSLdBI47
	 wzaWWySahFVE7VIBvP3Ra9K0qyfVj25mKhvBrj/QWq+KikxomdG6IsbmZIMsG5VwlimpT
	 PX23WXtHtG6SHc6A9SggxDHeqI+hcVrScQNr71jRlGtrqLIRLhQmzHp8EVG7YAd1QoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=REiWExTh/wB53Vk+WD+bn4MmzOhVMasEYNiu6idhb1c=;
	b=o5FlHkqgX6r1gxi/Rnsug6X7eSyW80fxcSWCF5pB6j1vA3kBWcG4i3uUK2ktqzKgTFH0
	 RwmkajOOgP11Tt1X6+mzXnEqdwFV9iqrEwj6i6YRhCAyEMbKL9cbFTXx72E1leRVPaJdc
	 Qb6WMpcIq9E/GFNoI2iFyxq1sVxYpAa7XgYC2H+eDnAzFwMlxSpiq0F94z2D2qP/L5596
	 pIgwgJzA5KL84MrOFuGm7Vi7dzT0A+5YVkkJtq1+ZHlBVF0Uxg3/ypCiVTc4z5HCAbggV
	 0cLkGguJC2cgoV2qxMZQEO9oYTRe598R237+j5BP4y0XqxxDw0r1PhVX7X7/slFHH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyU9bzjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ECE606A330
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyU9bzjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314501F000C2;
	Fri,  4 Dec 2026 01:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347536;
	bh=REiWExTh/wB53Vk+WD+bn4MmzOhVMasEYNiu6idhb1c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AyU9bzjcU/UIWeQ6mQYsXstJDmfet3hSrX3mYCuwf/4RLbim6uioHv8uynzsefbjM
	 D/BSjw0wCeF7Qk+nMuCByWLORxztGKQu4Esnb3FNmJvjP272JLKyBkcOUpzwgSHbjR
	 WmXRjuUAKV9LgplLMNemgXjIwBHL0NMi0pj+zw4nJzH1jY8N/hLYPrPRgn8hFXBRl8
	 Vz+iC6C4ZbZ//ITVRvSq3UsewNlFqDV6x9/K5sitoQ6ERBh4SxJOJ8213nvZBByXCN
	 M17/VbGdE5bBONLk1COqujKOC0otcLdzluAfC1RBe69pkDXAr21dteidsnBRQdpKlU
	 ik3Y71L5D6e3w==
Message-ID: <sashiko-outbox-248886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] perf synthetic-events: Use PROCMAP_QUERY for mmap
 synthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261204010452.1937224-1-irogers@google.com>
References: <20261204010452.1937224-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:25:35 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("perf synthetic-events: Use PROCMAP_QUERY to synthesi..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204010452.1937=
224-1-irogers@google.com
