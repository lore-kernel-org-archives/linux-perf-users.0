Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773543;
	b=FRGaEjokk1DfTbj3EyEW4U1dBJvB58W9+ZBuevvvC2XTmchlbP8sA+OL7YnbEcQPpWtd
	 Kz9DUNqCs2iuDQxWXxjSqtd/sR5xGLJIOrSSKKzV/E01tgmenisKON93VZS0lHLAPTkia
	 Pm+Fk5/sr02UQg0jkmZsKxM5EXL1gSEIy4Idu3Ftnq3/JLZrNCnAsm/W2Mkt/f43EV1Mt
	 nFzivcVXUo6BXdimHUaGZeeY9jMRlw/ZvVOYT2r7uROp9CFxbLl2hcm58BaY9X31ze5WO
	 lLg79gl7RD+3MEVxWkKulzY5ZJjvTXrw9xmTkz9nB0bgfSxJ9mDt9HuuqHHK9BSyWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uFlUHpOGXaNAVfalcajurHsjwNfdvslfsj+XROHW5Gw=;
	b=BE5VrqiMgpyeM02N+tmERaM9nRXag4rkl3Zx35UMD7p5ZVMgK5/VOKCldcE30cvfo13J
	 Kxj4CkmMEf+HENDIzGjlQYMk8NubWJPZjV2D+W2yv8O7OsDS7jzXS0Ah6tVcs+pVGkngD
	 3TcwScEEvuUsbyAv2CUueU6uaIMzreVvvP/LlPBEkq6+WONA0ezBchGplu4ZcJJtZb4Xn
	 LxsXXqObS8BgBm0NJPgJcdWdTfR9mxEnavYDh8EpUYhJruqYS/ocXD+DqD2fAlJAlIvy+
	 UZMOcGJyOrZYJBLt/cEGOIG5apRFYXfVk4CCaIMZMYs01P0fuy4bj6pZhHj2LwF8ifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCO3BdMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A382606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCO3BdMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1BE71F0092B;
	Tue,  8 Dec 2026 23:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773542;
	bh=uFlUHpOGXaNAVfalcajurHsjwNfdvslfsj+XROHW5Gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DCO3BdMmBHLx+Kx/iITublyW6Hys0R77LdhpnKJ2qaW/VU3uDpkiha3xMYbowFgAU
	 lsRzXT+AE/qfbX9sWdYWDOBTeOa2wCJSQkQOMZcBw1kLZR+OkZE4VCYRNCtxP4L5xe
	 DHas0ZnQ9fMQjCDty39VKFTCTnyeszsnHr1yiWuTbFRKERH6JI2ULYA3Z/pXWK6pd5
	 6yUleGCQbhCVbJnzrl41bFI6gV9SkQ2FJOROTcaRD3dEgpNZ3hHDmDcC7ldUxcBUJ2
	 SsXOcOGINqEIeOG12wltJ631Jnfd4qMj60Ogc409bTovJFlOVVDP+Fxdza/byvqgg6
	 HMFV8vHxGPiUg==
Message-ID: <sashiko-outbox-257685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/5] perf/core: Throttle a group outside the PMU
 interrupt handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208231707.58243-1-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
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
Date: Tue, 08 Dec 2026 23:45:41 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("perf/core: Throttle a group from an irq_work"): 5 potential
  issues (1 High, 4 Medium)
- Patch 5 ("perf/core: Do not stop an event ahead of its group a..."): 5
  potential issues (5 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208231707.5824=
3-1-john3@mailbox.org
