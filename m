Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860020;
	b=b4Yuxo5V1eQf04h0gm3VIgT6ZhwwxoPnjtne6ZsuHx1cBMEeN7nP2P23LMFUG5dVedB1
	 lNY2C3+V7YGk8NglKS3Afnnnz5TuuDO4QnvCXmf7+KFoLwsQVu78Pq03eb5y3hAERvqev
	 lS+Kaomc8OSGjx/XbC5rttT02r8OE5b4kRKAmBOHp6aj5geuPLlbefug1xqirRBm22es8
	 pfzFUmYpVu3nZAi2YjR6WSztB6TbmvsA7S7QmiNR1f7XC+FbnSZac0Bk1FFKVikVqOBWq
	 HHOUJ6Z4s4QMWNGfuc9DZQDaBaktDqM1zJWqklPRe636Ir5iELERc6YhyKfyq0ryVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UXWUdaJzFW2FxX7He7hjmUKhn9Oy7+1yRpO9QzNnZOk=;
	b=gRGNS+5Uvn8D0qZNAKbKEAD/cK3ENyG0TJDBreaiEQw5fQDQk4MEto90M/IEHy0jFlfS
	 Kthz4Qbm8fmemWaUl46PCu0ai2CGUaCYK8eeOiVxzzg9z3MniEl86iJfXgRVfZ/d4uevj
	 uofpPOMyQZHOteBZHC+3WuKLKW7phqRSiSnlQIMRzWPAfE2wVW+1o9gfEHtaNdaZy3kqO
	 DXNnyfVwsmj4nDKgl1JwEJ82xpOKSqudYU4B1Y28OYS4USTKDVKNoOFxZi+MapE3yPu5P
	 tjr28w04XNT7aVJ5zrj0ue/XMTiSTwoefeOe8etgkM+oOP8U+aOYzYhhLSBKue1XPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV1nmCZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE97606A339
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV1nmCZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE9C1F000DA;
	Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860020;
	bh=UXWUdaJzFW2FxX7He7hjmUKhn9Oy7+1yRpO9QzNnZOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MV1nmCZ5K9ydI9CvJ3BJAi3ODdFH/s0pLpD/z6gczd4Gl3yTEMfbwYqKtozIQoSil
	 ZMDLcC+uNRqi4dUn7owZ/1FtJWMxzojJFgp+GAuTBr6epdNxfiM3g8FmFT6Mf0k2Nt
	 iFEnlVYTSvzlm35UZRIA4aNusUPYV/Uycnam+FbZuaxzRethrjpi3JTZhNavZRPzlv
	 TDn3q/RK/CVyS7Xh7wr4T4xXgXlt4R0pHctJZrkQwkox6r7q4XJtVM2i7umUD0j2F2
	 FV47Codwm8zSwOYWuQZ9Ha65MlUqIAl+32U+2KdfCF4i0aOyYU41RJGuGly8175vMB
	 LEHtspUlCaogA==
Message-ID: <sashiko-outbox-281702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:33:39 +0000

Sashiko has finished reviewing this 21-patch series:

- Patches 1-5, 8, 9, 11-13, 16, 19, and 20: no issues found.
- Patch 6 ("MIPS: BCM63XX: make the interrupt controller locks r..."): 1
  potential issue (1 Low)
- Patch 7 ("MIPS: lantiq: irq: fix irq_set_handler API misuse"): 1
  potential issue (1 High)
- Patch 10 ("MIPS: traps: enable interrupts before sending SIGBUS..."):
  1 potential issue (1 Medium)
- Patch 14 ("MIPS: SNI: fix the ISA cascade interrupts with force..."):
  2 potential issues (1 High, 1 Medium)
- Patch 15 ("MIPS: TXx9: fix the i8259 cascade interrupt with for..."):
  1 potential issue (1 High)
- Patch 17 ("MIPS: KVM: free GPA page tables with free_page()"): 1
  potential issue (1 Low)
- Patch 18 ("MIPS: KVM: make the CP0_Count hrtimer expire in hard..."):
  1 potential issue (1 Low)
- Patch 21 ("MIPS: Allow to enable PREEMPT_RT"): 6 potential issues (5
  High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 6, 7, 10,
14, 15, 17, 18, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com
