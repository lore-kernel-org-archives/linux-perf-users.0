Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859186;
	b=A0t74fJ97lsuBssxokN9YJKmCsYPnjDjaFm53HNWjJs1MN2wZSZRsppBBQOsY0rCk9Gi
	 y61ZhIusYrJMaP7pI7hV795yLaompMFO9RKCS3jIlA3ZFqBDFRE6E0S3LrIOhqb9LrHiF
	 WSvX7U9989gBK0jcy/PISFSGt8RNHgJLweRd8/M5iLnu6YM+4jwjLXLlhzotLy9/NgNPr
	 +k2cAhZ9uIOZRnBs1RnJYfKklo4JF7JWl86V89dc+HuQI6q0wEH3pPLNwZY1vpimcjBya
	 AqO6/iPQsce8sWm0S+cAKHEg4FJ+OjqaPctCl+VkDQdH+TznvS2HlXi3gi79Sxl1OYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y1lf8BFIrVILGoyphiQMnPL2YYaYjEEskJNDhjn27Cw=;
	b=n0Rnir2Iklnw90jEsQsAhZoIP2zWcVFYFjclangvho5BeDj5pKE8DCNKax/f5ObCxqU7
	 7mkGI34jR1nScckaXxQytD0uGeTt7rRluxVYibRrU1Ua4AT8s/wffPM9gqKPBS8ariKPX
	 doS1J8IDJFty6ZVQ/xtD74psmlt1iUExqEt8p4s5ryuzRGO8uhXx6Vy+25zWcgSELdHnR
	 Oc8EDsfL83yxvdDd1TLjTTifS7oeo/IV4TbFrjdLaLqF5DokZURPrAVX8wptbwZRMqqnG
	 TGzsflKb9sOsqD9M7cXPOqNhOc9GdY3bbQMy0e8LukUreDMcvdTDP3IuGikBGXVmHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGIR9lGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B555D606A31A;
	Mon, 21 Dec 2026 13:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGIR9lGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A9B1F000D9;
	Mon, 21 Dec 2026 13:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859186;
	bh=y1lf8BFIrVILGoyphiQMnPL2YYaYjEEskJNDhjn27Cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SGIR9lGwAMxOFt9s8pVfNUgZPT9mbc3RYFMfUKDYcVnFwNjG48fh523l3MNWCI9sV
	 htUc1O9Pyqx81CR5QCmGvQ9e7vFc34TA+8rPNFtnH+tbZUzEBlvtjl8FTH4TSaIC9O
	 ZHdyE24Dyz+yfjL7Ev+d8IBLK/ZnJDSXGe6r7QIf/acjEA72+GoZAeML/c1ltZ42lx
	 drWNpzlzMfrfPbKJK5q+zMazczMDYOS+YVIEBy07znwdPqVQz819d37Xw883gXFlK7
	 wJ6zgEitEn1eu9QFW/o+7mPCYvh6eslMSfTf6cf6aunQwkpQz9kc7kwKP7LC7hurJh
	 i1Eu4NCSfs4Nw==
Message-ID: <sashiko-outbox-281678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/21] MIPS: KVM: make the CP0_Count hrtimer expire in
 hard interrupt context
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:19:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: KVM: commit message misstates VZ vcpu_load() as timer
  cancel site
--

commit 5fac22dfc180d903bf6250931eac0a6d2c237a2e
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context

This commit switches the MIPS KVM comparecount_timer hrtimer to hard
interrupt context and replaces hrtimer_restart() with
hrtimer_start_expires() using HRTIMER_MODE_ABS_HARD.

> comparecount_timer is cancelled with irqs disabled, from
> kvm_arch_vcpu_load() and the VZ vcpu_load()/vcpu_put() callbacks.

[Severity: Low]
Does the VZ vcpu_load() callback actually cancel comparecount_timer?

kvm_vz_vcpu_load() only calls kvm_vz_restore_timer() ->
_kvm_vz_restore_stimer(), which updates GTOffset and Guest.CP0_Cause
without touching comparecount_timer.

The other VZ path that cancels it with irqs disabled is
_kvm_vz_restore_htimer() via kvm_vz_acquire_htimer(), which calls
kvm_mips_freeze_hrtimer() under local_irq_save().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D18
