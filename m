Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168404;
	b=TGAwabYe2jUbJx1q8KWUQmCVJbGKjFo6YNRzOSyEhWzy9WSxpT8++4CMJwICLUWfYIsE
	 nMFPhC5jd37OTIIzOzT1jxLaOLakSkcBQPHKsMIhWX12nyZUo/Wp5QmThMjbR/fb1g0Hd
	 zGMiOjAa3fDcWWroK+d9H7928bmWXgvLVRU/J7SOdSGIz03bHpeVB5Zu5Ara+sOaSObou
	 PktCOt7ZyE7ifM1qaZZi6oqd5Xbk6j6naZ5bF6xhfd6X42xE6P+nm3L0Vcp/Jn6NSL+fI
	 72b0FiShBia/M8xia8ITe0ZuSFPf7UMSe2GCL4zPsua6cW88h1To5BCfZ9di5K2LudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2wAsR04pT5fYdBAgVpD4Yg2vVA9Ywrnkz4JChWf5NuE=;
	b=iY1irjNv/ULdHtWEVwix98+fmlX4dwhPYYCRVKdi35BOshWIqO9iC0UDJ7r2UcdO8UsE
	 vh0LL0tO5i+FMEVR8gcckQbh0eJZ1NHYZ+DJAnkel5OeHGOXEgUN38+mXduP/39gaHiLN
	 TSc8D1YZX+qRg4pD48GVNAzR/sLVHgDZKpZ5T9W1uMc9Ptk8bWkjXMpnMTT7v67WTRaIX
	 jbbfPL7HN5koYLIVMKkO74ZlfZjZgDjPNdlDHZ8OLpIqXRCf9SS92Ias9UV67K3qpO9X+
	 mefz0wjBUIHoWH/9EbtXPziQKYCJI1SSduAizDm1XVmw2YD0Myp7sD+rnniahia5Wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrw8z5KU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0E3606A31A;
	Tue,  1 Dec 2026 23:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrw8z5KU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06E91F000C1;
	Tue,  1 Dec 2026 23:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168404;
	bh=2wAsR04pT5fYdBAgVpD4Yg2vVA9Ywrnkz4JChWf5NuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrw8z5KUUdr6aJNXE+/0JJcsVBpX1nucsxwdRkOypsIq2cH1Ta7Dq9eanC8xmWoR0
	 cqvBLx2XHmAy1t3gA9L0rj5BqmN4ThdnbyeEYSjha9SlecTOGbcJ/oMW0LmXHCdkBj
	 cpg8a1U1fakYDhh1Ug0ODxIqFaw0RJD11QDFop+o4m1H5Yde0JeVXQSU0jlAkJFJIj
	 czZscmj/uRy7nsWocK4QeJZPc4QLAYeqUpvkbcYb44OgA/AE6tHiKY9UA9FxCwxskG
	 9I92gDHxPHrHlm+L1l4ppD/fiOUHlAkRSbTytAgNSNjDwbo9nnkyMpe8gWKDCoB3px
	 TjCTm2mf4jL4w==
Message-ID: <sashiko-outbox-244424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/16] KVM: Add NMI-safe guest-to-host IP
 translation infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261201232116.1988791-4-irogers@google.com>
References: <20261201232116.1988791-1-irogers@google.com>
 <20261201232116.1988791-4-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 23:40:02 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: host-wide IPI storms from synchronize_rcu_expedited() on
  memslot swaps
--

commit c3fd2e2a56f630639fb857330005768b10210e44
Author: Ian Rogers <irogers@google.com>

KVM: Add NMI-safe guest-to-host IP translation infrastructure

This commit adds RCU-protected memslot lookup and no-fault guest memory
read helpers, and wires up kvm_guest_get_host_ip() in kvm_guest_cbs for
NMI-safe guest-to-host IP translation.

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 83e727bf6452c..7935d4a346a37 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -1658,6 +1658,7 @@ static void kvm_swap_active_memslots(struct kvm *kv=
m, int as_id)
>  	mutex_unlock(&kvm->slots_arch_lock);
> =20
>  	synchronize_srcu_expedited(&kvm->srcu);
> +	synchronize_rcu_expedited();

[Severity: Medium]
Does calling synchronize_rcu_expedited() unconditionally here cause
host-wide IPI storms on memslot updates?

Previously, kvm_swap_active_memslots() only synchronized the per-VM
kvm->srcu, which completes via local barriers and per-CPU counter checks
without sending cross-CPU IPIs.  Adding synchronize_rcu_expedited() turns
every memslot create or flag change into one global expedited RCU grace
period (and every delete or move into two, via kvm_invalidate_memslot()
followed by kvm_activate_memslot()), broadcasting IPIs to all non-idle
online CPUs on the host during VM startup, PCI BAR enumeration, or
dirty-log toggling even when no guest perf event is active or no vCPU has
run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201232116.1988=
791-1-irogers@google.com?part=3D3
