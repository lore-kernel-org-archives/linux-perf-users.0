Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256020;
	b=nOJqiuRYAO+LRByCGf4mzqfJf8QLtb/J4FuZ91iwC2CbtJzjFZrLrs7aL2aZzAXD4wxo
	 7BgtasvsNLQEm0zwrZmF5z89qhBKEHAp7W3SKAw4gWLnLY7lXlKajKtph4P4GtJsbyyIb
	 riE+5BdyaYVape0PZEmOgNpH7O5KUEaAb2K39A/XdMLiUdfA4C1iuAXxubY69f8ilK1K3
	 2iqNj2E0j2vyJiW1DlW8UukcQWBzZxpMuobEHZBLAqGZleuFpbZe6uBdYzdTnEVDT/n54
	 tISlAvyd26yk1SSS9+0z9waC9CPTWOG5u47tvALHv9yu1VsMW+fDaRDVHe5X9yeRsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6CWuiqYulbiXLWSzoMe0RWzb+5Ct0T5ZN4Vbml1UFH4=;
	b=ZEel9YKCd7vRr8qLKJHa6dCBDsHg6vkKwJlyDZMMTXz/sdPvCJgC8tf3Tc1iAsXAkC8s
	 jODuTdl/UqpVBwi/WCKWGzKiqCs35IgMLNidSUr8+Tun+ah8AaxCFl0fgY/jmhho1EDHR
	 WLRQsytpdCdVczrc9HpMF1+CckcpM5FVMQTIPwMQa2q8lRYnE3IcDVprqRT++GgVzCmst
	 Xi9/WIoA2bkrtCjfiMvPFkoHwpQqV6SrJXbwF45oUcNG7vGfiV+CsSmvr7JF/wSxMTWNb
	 /bXu3lRixITN1elTC+XEJjdH2PJifWaH0qpHh86m2qt0358Ch1QIHXfzAM3j/+W2RkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQDmg6dT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4D2606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQDmg6dT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6FD11F00936;
	Mon, 14 Dec 2026 13:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256020;
	bh=6CWuiqYulbiXLWSzoMe0RWzb+5Ct0T5ZN4Vbml1UFH4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kQDmg6dT2gE0j+lGG8yIJsU5SefYoKls0u5mqUxdAtqlc1bWgODbgYzePIgmFktsl
	 L0Iy2ZPKaPNDXTYkCsPMPwSKPvd1adBzqU7QwfpicUIyIhqwRbSCE75jRWANlmC12I
	 sp1vsjQZHldC2zLliBzL7y4ObHDaQdGNEy6AWD4w4IbyHuzQbich+w4/ONhLxdcri/
	 7VtVc2P489CUdhpFcZ7gHN/hd7NC9xHd1s+aed6vp4P0+H/rzxprSjpCDInBSG9aCt
	 syIHYRBrgwnUbVml/zgc+RW2S4m8VZzUK3FhLOrXTfdvnM0LoKcBJPmnk/QHqGebcL
	 4cetiOfSWs44w==
Message-ID: <sashiko-outbox-268639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] arm64: hw_breakpoint: Fix stepping over perf
 breakpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keno Fischer" <keno@chroniton.ai>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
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
Date: Mon, 14 Dec 2026 13:46:59 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("arm64: hw_breakpoint: End the step-over when its ins..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("arm64: hw_breakpoint: Fix ptrace/perf single-step sh..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-arm64-hwbp=
-stepover-v1-0-2f2edb5d42d7@chroniton.ai
