Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858649;
	b=n7Vbm0cou+ztMAPuhslH6SJmnzt4YETaHzOpekxr5vpqFJx/lW37tn3+U3SO9CMzQ4HO
	 Gx2QhD5l2lhuiFEyNJqZUzsXWkV54klpjP6Oj4sxmDf6YMFcd609PFXhCO1sGUqXWOINk
	 HdKqtJFdqtSuP1vqj7QQO/kvQRCwyhlzetaQGEXo7oMNfkrxSp+5PDUxvl263qgCZ8W2c
	 XhVCMh64CqXQXB0XyUT5K0jlp5ePCK10sR4Sbl/EdMeAmouJ4HlrqGa+9TSk7MBsOBQs8
	 MbydzvzgAZ/Dmf8zHtTDLNtDd2B4MOl1GJqQlaoHEgJKvMIafU1ooofR+TxoMqjFpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EvBIUdojE4rg0DenpDuSZYUlifRcxgM0jdg0HJre8/g=;
	b=f+pfcknrmqYH3zIuzYtDXelntUvJaK2hsT+VbxWbW7/kwvdKXWMj1Iahl83cII7+KwsQ
	 IT5CoDXp7Ov4FxG8Sf2T/Ximkbj/9tEKxVBVrxzs7qs5f+mKijOBpkbPS7IFH8g4V4Day
	 00+K0pZpaoidODQFvExN9wn0U1YiYvun+zgvq8r+Zh0pBEUjmbDYag5woY8gl1whAv1yZ
	 UT9lTy073md8dvmRyWrMu3iwLCohsRmAM0yEh9pfYJQH6iM0OPaSgwzr5QM15y9DHd94D
	 oTa+ENYEW0K5As4/yOC/3PuFpMoYfjCEU0oDfNPUOxMvpve/5QXnpICT5tzJ4XJXeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T55Y6vto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27F9606A31A;
	Mon, 21 Dec 2026 13:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T55Y6vto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4418D1F000D9;
	Mon, 21 Dec 2026 13:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858648;
	bh=EvBIUdojE4rg0DenpDuSZYUlifRcxgM0jdg0HJre8/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T55Y6vto0lL6kRrSKhXuWhag7X1lJVHKqAhHx1vbkN2TTBH47GJYx7XdwxFwVitQi
	 Z+KaPXsJE36AT2tcoxD/twGyNM4slr2QyI3OTrxLlz36hju+EWoFaqxXJcCsHcBSCZ
	 pgZ1OR/UR5MC8SrDIeAoyzomd9eNHKKmvnXnhA9KC5v9Ta1ClXsZfQk0qBsslHC7hq
	 r4Jz1rEpvUNyBaoMH0kFiBOLH6p24KjR+K8K9xymhXYDTOjcGc1JzvgUz72QQge+tJ
	 OAOmW5MFI1wh1D99zJzIUgAtINMT/ZzugnhYOWhtDzfU+oN/ib/v9fK8DvfV+LzSqq
	 hNg5Bm0f6BcGA==
Message-ID: <sashiko-outbox-281661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/21] MIPS: BCM63XX: make the interrupt controller
 locks raw spinlocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:10:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: BCM63XX: missing Fixes trailer for raw spinlock conversion
--

commit 1cc7cd24662eefda6091dcac9ffb5342912d1f6a
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>
> ipic_lock and epic_lock protect the internal and external interrupt
> controller registers, shared between the low-level interrupt dispatch
> code, in hard interrupt context, and the irq_chip callbacks, called
> with irqs off.
>
> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
> switch to using raw spinlocks. Critical sections are tiny: they access
> a few registers.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
This fixes a wait-context locking bug where ipic_lock and epic_lock were
defined as sleeping spinlocks despite being taken in hardirq dispatch and
irq_chip callbacks.  Should this include:

  Fixes: 74b8ca3f3160 ("MIPS: BCM63xx: Protect irq register accesses")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D6
