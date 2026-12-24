Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139733;
	b=B1nVuCMRCgNRoP9DZgyrsYRMjwsmu3NQLewgpedvqJjXLmOgIssgRFemweK8qMNYa4P8
	 PywBSZBirIrO5FQeRsxlRJaQnUYHmwip79K6sF3PSZ+oiuHf+zkp235x8taZyCpjlPpZN
	 vgGFRACF4iv9uFiKlRKtjMoHkQUUv+/jPNaR1fxSSYAQ8cJ1+Y9KWP3wekOscWe1l+IE+
	 XLx1cel8Yngg8Ytka8C7R3pzGUM5FmiPXLEitANRQF8MIDgv8H+LyjE7XwbepeXa3eeG4
	 z2ru52LosxvEamiRK/8AIAuXoOgt5HI8PO7lP4IuJkcl5dXsf+C+6ItqizwiZe+kyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hjoy6zk/VvTiNm35VcsbnQdFxxvbwQhCHkPYFWpo9X0=;
	b=aDU0r2FM8e2yJGETl1FcEvMHIrgBV8n5t6XdNf+VsBxgfD32DVwpRKJl9gtU/i1CSoj3
	 ZynR2Ans9ivk1Vj9JUrj2KW+d2u3l/RNRNH60qyHtby+K5SPbyxiFC8o9N756S8Jg4N4Y
	 djRMoBkDNo+cKobGF0YiKyD4Yn4DLaeaknHbYHgq5F/29vBCwdSD1aJwNKP61OywSf4QZ
	 Vm/S8Fz6O1RIIlAwXlQg8COOazvyv/Pb2C0EMU2lmMvOO6QCSMn6z59RzMSuj/adJc1w2
	 4IsS3ajEogfMN5dCvjsa8sgayrI8/rHjX9kNmZdO8Y/3++35yTXGQe0sKvKIJrUkTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goxAdWaf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEC7606A31A;
	Thu, 24 Dec 2026 19:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goxAdWaf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B718F1F000D9;
	Thu, 24 Dec 2026 19:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139733;
	bh=Hjoy6zk/VvTiNm35VcsbnQdFxxvbwQhCHkPYFWpo9X0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=goxAdWafYXM70z+CSjoo9BxIq+BDLblHn4vMj2JSNMGhTnZvqL6LaTmMpq6NJZUFo
	 y+c+JMZObPw/TlbU5mJZOiC2IeFUj1VKB1mRsWqF6d3qp7Tqv0y5vBV6yPDZCp16/n
	 EI8Tk5ekW7kI1N7caXYecVzc4mRL2Ou68gneOQLa0HiFIELvxbzGeVPuPb56dSN8QS
	 HUNarIwOsNDwjlUfjJDETmzjRU8MNAW7M9UIgQervGnmwXCTuea2paAng3BiDMF1cq
	 V2AqBT0QegRPGZXrk5Tn38NzF6E4nIUrcJ+p4RWMFX6aXy6BFhUxLQPuNSBY6apzT8
	 EyO0gvnG50WFg==
Message-ID: <sashiko-outbox-287635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/33] MIPS: SGI-IP32: mark the CRIME error
 interrupts IRQF_NO_THREAD
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-24-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-24-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:15:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: SGI-IP32: Fixes trailer cites 1da177e4c3f4 instead of
  0f462e3c1281
--

commit 8a44354348a22b0291c677022d373a6a17e57d82
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>
> The CRIME memory and CPU error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
>
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and panic.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
Should the Fixes tag point to 0f462e3c1281 ("MIPS: Allow forced irq
threading") instead of 1da177e4c3f4 ("Linux-2.6.12-rc2")?

Forced irq threading did not exist at 1da177e4c3f4 ("Linux-2.6.12-rc2").
The early-boot crash started when 0f462e3c1281 ("MIPS: Allow forced irq
threading") selected IRQ_FORCED_THREADING on MIPS while the CRIME error
interrupts still lacked IRQF_NO_THREAD:

  Fixes: 0f462e3c1281 ("MIPS: Allow forced irq threading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D24
