Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858987;
	b=u2z5M/cFL2NjTpIyE3uZhVGpdHlfDvMTZUJVGM7eFsx+UM1jAa89Z9TKg7N7BuqpfwA+
	 9wwXzrorphmkbmoU1HcTV5TJCG0WB2W13LxB1O/bMow/yGKe4EEwQg/Q9ALt7ZHTFi5EU
	 WCe3tCo8JnRzssClo5ihI9iLouBDgHRjGfncdcJu1V7CqFqb9ndNg3njRh9WOy0sAGeKz
	 GwFSAzP73xNNB7EwrnYVr29dyHA/fIDVjo8AUwFYY2OJRDUORYYgoNgEvZS3058GGdQni
	 5OQwe2hXJKW6MGyArjPPX0cb/baqdbI9M5A3YW209KzYXXKs+AFejqdqzZJtKFFN0Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3500wU67ynDsB1uRpTbYe8xGRk8Bx7qr9jYHXQxe/gA=;
	b=kZo9BLkZz3WmlJnP+BZIi9N2lhU7pnO4O310dxO5pwU+FiblJQ+Yx+j5gElmFctlChuX
	 umMZmhSmu8VuzkL3bOfSmPb0Y5/tnDPAlLR0gVcG/PrNVF4Ywty9dlcmB4D0nV72aL31K
	 ij1wjmX5NO2sf6+MBBlOD81Ro7DQ9S34C/2f5bZrEfCJKoBtq2jL9eSAuJ/9VJTuIDTga
	 bl7k3flN2JCXfYf77maC+4u2nVge1SruR1VClPN9QhfrdzEMn5CMAsWtb8NrmdjPfcxOp
	 zUvyKKM0uRiYRVvu0WfuLTs8DbSKanPwPvidROuXUZ1vWcvzO3brIBd/6VGwtDmEEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIWwCwpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D01606A31A;
	Mon, 21 Dec 2026 13:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIWwCwpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BF81F000D9;
	Mon, 21 Dec 2026 13:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858986;
	bh=3500wU67ynDsB1uRpTbYe8xGRk8Bx7qr9jYHXQxe/gA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CIWwCwpxiABf6j9SYS1TZ2JUu1tEKp2cCLVIkv+O3+3Ikjbx8jykAJFFfP2V3+cGJ
	 zAqMPhUe9zdIxcu2r54mN8mXasUUCztAYbCsswhO/1KdpzM8vIHWLUFwGIJq+KDJcb
	 19K2IGUwhUKnhWuE4CqIqsBece/7WpYiNWANY30gO9He4D1ycJ0A+MFCtOyoXeXzBT
	 T2KM/V8sdtKPBwQszts5dFFvPQM/1Wfu7w8tg3g8XB7vkUs8RC8XTNcdIhXQfCzPCo
	 oOsNGXSS72wYym+n5kaZGuQJIalFLYbOydTdUoR402XAtntgCzyKP3Eo/vxcxsL1yy
	 +ueN7vUjGx0oA==
Message-ID: <sashiko-outbox-281673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/21] MIPS: traps: enable interrupts before sending
 SIGBUS on bus error
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:16:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mips: local_irq_enable() before die_if_kernel() in do_be()
  breaks kernel oops
--

commit 51ccaf6269de3ef123672029c4e268b940148c63
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: traps: enable interrupts before sending SIGBUS on bus error

This commit calls local_irq_enable() before die_if_kernel() and
force_sig(SIGBUS) in do_be() so that sending SIGBUS runs with interrupts
enabled on PREEMPT_RT kernels.

> diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
> index 8ec1e185b35ce..ec75112d36b43 100644
> --- a/arch/mips/kernel/traps.c
> +++ b/arch/mips/kernel/traps.c
> @@ -490,6 +490,7 @@ asmlinkage void do_be(struct pt_regs *regs)
>  		       SIGBUS) =3D=3D NOTIFY_STOP)
>  		goto out;
> =20
> +	local_irq_enable();
>  	die_if_kernel("Oops", regs);
>  	force_sig(SIGBUS);

[Severity: Medium]
Can calling local_irq_enable() before die_if_kernel() break kernel-mode
bus error handling?

Unlike floating-point traps, bus errors can occur in hardirq context or
with an IRQ-safe lock held.  Enabling interrupts before die() runs allows
a pending interrupt to re-enter or self-deadlock before oops_enter() and
show_registers(), turning a diagnosable oops into a hang or stack overflow.

It also triggers lockdep's hardirqs-on checks before oops_enter()
disables lockdep.  Moving local_irq_enable() after die_if_kernel() limits
it to user-mode faults while adding only an inline !user_mode(regs) check
to the irqs-off section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D10
