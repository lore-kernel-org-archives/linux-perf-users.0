Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539200;
	b=KA8DRMyy538y11Bv6tkXvrhr3Yxk3Z1eEtvkqG9XoDZnJ80iI3qpK7vixTmWMld+6xbw
	 ESAggWiObOvj4xaimrjFUn5Xv4H1ymb6w7ToBoumOKNTJI+ltXH39ltLenuDl0kioPPOp
	 uFA0dC/LWWa+eGrrxkq2gXHaLTPTFC4yiE+9nOuGJjWTKrmu4HJsNqJke6hCKFp9cCwja
	 ADb7vRt/ksNO4unwSi3eP0KC7z1q1FhLJ4OuYnJ3vTtCXMde9fZBLQtxrUXX50XLsMWBY
	 1TuY6ORXpqumvhPfy8BtvUaGhT/sebhzoSguwaOeqsZa9t1EvUeU673HFGjXkpPMSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1RzG0EVx2+PMKJzOHGC24N1ItWPyTUQ3PMqucrZc2/o=;
	b=bOkntA4aYYbvIBs5Mi0X96SYoTAMKoTUrtutQIxlT4iHNsNiCZOANA7EkumpL6IwRY68
	 n6gNd+NWZU9jIT5F59kZ1rgMuFlJZApG838w3pEXVOZby09yf4drGLYl74h8t4pIjMad8
	 w/e4/o3i3iymr8E2HhiGzTv0slvMf/jNFenm371xjaytbfUJ4BbCOsDeyTVXOYpzJ0BFU
	 mScvqovauYzigHkouEQUZy1TAC0Tnd6gYWmp6q0zAunX/xfpsP6TL6qDk7/jJ9K3vH/Ot
	 Wf7IHvz6UaLRf0eLOF2HPfMtfb1pqo7hvBAsDep88R6wSRKh+Pw41EPWnGINec8XRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7axwjbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30FD606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 20:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7axwjbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7F61F000DA;
	Thu, 17 Dec 2026 20:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539200;
	bh=1RzG0EVx2+PMKJzOHGC24N1ItWPyTUQ3PMqucrZc2/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e7axwjbUGvnjg2I5wN+VNpJJw6YDNa88uE/txmuZsG4qfpoz6IbjwpDeUjuCJyy7q
	 71uo4GOBJ6tjm1ywkKESmdo3Iz6ro6pb4WFIH5crm7/JstOBZAz9woqr8+zXVSIMqE
	 GPp62cXPqUBbFuAuEn0PejcvrFygQUKRj7TSYjl+UMKOZFhYhyAARuoOrIebzYopot
	 gE7WsCK6uOPUEP5ewVW5/3LyY3e7NGT6kqYK2QOiRSUfRYthhdgvzsSflWH2yNe425
	 U0FN4rx3qVNFUe+eJ0V7uUy5GDU3V0Bh8sliJrZdCgck9kEq4EBqcekfG9hL2AGsfZ
	 blxcdlC6LpLqg==
Message-ID: <sashiko-outbox-276182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] perf jevents: Add Zen 4/5 DF PCIe & CXL BW metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Lefkowitz" <jlefkowi@akamai.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
References: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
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
Date: Thu, 17 Dec 2026 20:26:40 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf jevents: add Zen 4/5 PCIe DMA BW metrics"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-pcie-an=
d-cxl-metrics-v1-0-8de65fab1d20@akamai.com
