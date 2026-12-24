Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140138;
	b=ddT1I+fCCOhodO5+euTIauRHa179sP3NhDqWNKQ85AoL7jbGQj685SEu0NYeC0o0LX7m
	 wFZdshSlKKKtluhPzXFUBsB+e4z3EFm50ZBel/KB3W00jDwzNHYWrjr2XlI+qG3vV3e1k
	 qpNDKX6XdcyXtgyOF4rI6LTlTYi0ntbUe/pnu4sopfHK+cRRGym+uuIPFpmt0vBjAGNxb
	 A2bjU12hJxXtNeMiOU0XaXIsCnLKdtGGn0Y8LBx2zy3erjbvEDP8S2oFDG3WWCqWfg4Ur
	 unSy13vZo4llPw8nuSBpO1MIlLpkHX0grkUlQAR4d6JQWpRExn2E2zBwRimgV2noJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3J7UqvjhlWwcM/kkIUneI6QcbY0iKUv+h1Hio5K9P7o=;
	b=eZHjnzh3IwRl5d7w2CaAXy50+tFIFHZR0ZpsMUlN3IRJw3t71Tm9aTjsKBlhOX0pfTei
	 /1DTUvm8vLjxoEHBvZXvsPsAQPEbm3N09sv6v/kUtBHUnI8FebNWdh1fXP/94vqYRo25+
	 jBRp9AHB0Rqq085O3MSeJ0d8k5YqMFKBl1NlDRnloNL/oqPxZL4uYYKje/WOzzc6Uhcgl
	 hGhpViR7pYQDQzQH948R5IyR56tEOONF3AQUoDOec4Q55DyuxG1JwG6yoaDPCwl3zkoey
	 E+eFxXFwXMWhzgSj99qzcPPdoI5sWXqRU3V85XjES6tQdT5+33xLfQ7iONZM7tNB2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2pm1dWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9589D606A324;
	Thu, 24 Dec 2026 19:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2pm1dWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3630F1F000D9;
	Thu, 24 Dec 2026 19:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140138;
	bh=3J7UqvjhlWwcM/kkIUneI6QcbY0iKUv+h1Hio5K9P7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2pm1dWEM1K9VDGYUgCNWmbxv1uM9S8Qa+QaiNW8P97Al5lIKrxbXtwZgtw1KfKb7
	 7HxW/6tyHVC9K8v6Ohd8Rr5bQL1hU5jIQlb2Y1xpUG7RqOoMBC5/fb+jxvo5UivuC6
	 CVoNze5wxXxI3KC8umcR+jvMxWFzBhnCdZMbUK1EJiYk0zJS0Z/eLknMpGEjtpQoqa
	 UnHwEhNVI4sU83c+2RJnKMHBboxk0vmX2VPn8ulHEsuqClZEbuSJ6kpeAIu00aOE2s
	 +8CDf6ad8fupkP4JA3cFKMYHYPALKxOh0yRUKp2tSAvvojdo1fR/lYzNJquhTbURsv
	 SoB5EXQ0I7PUQ==
Message-ID: <sashiko-outbox-287651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 31/33] MIPS: KVM: allocate the wired guest TLB array
 at vCPU creation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-31-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-31-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:22:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MIPS: KVM: Octeon III root TLB state not rolled back on VTLB
  size mismatch
- [Low] MIPS: KVM: kvm_vz_guest_vtlb_size lacks __read_mostly causing
  false sharing
--

commit 91a8cb88a94f77dfe999c344e648bae0ff1505da
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: KVM: allocate the wired guest TLB array at vCPU creation

This patch pre-allocates vcpu->arch.wired_tlb in kvm_vz_vcpu_init() sized
to kvm_vz_guest_vtlb_size, frees it in kvm_vz_vcpu_uninit(), and moves the
kvm_vz_guest_vtlb_size initialization outside the switch statement so
Octeon III sets it too.

> diff --git a/arch/mips/kvm/vz.c b/arch/mips/kvm/vz.c
> index ccab4d76b1265..ba660bd8d7876 100644
> --- a/arch/mips/kvm/vz.c
> +++ b/arch/mips/kvm/vz.c
> @@ -2461,22 +2461,10 @@ static int kvm_vz_check_requests(struct kvm_vcpu =
*vcpu, int cpu)
>  static void kvm_vz_vcpu_save_wired(struct kvm_vcpu *vcpu)
>  {
>  	unsigned int wired =3D read_gc0_wired();
> -	struct kvm_mips_tlb *tlbs;
>  	int i;
> =20
> -	/* Expand the wired TLB array if necessary */
>  	wired &=3D MIPSR6_WIRED_WIRED;
> -	if (wired > vcpu->arch.wired_tlb_limit) {
> -		tlbs =3D krealloc(vcpu->arch.wired_tlb, wired *
> -				sizeof(*vcpu->arch.wired_tlb), GFP_ATOMIC);
> -		if (WARN_ON(!tlbs)) {
> -			/* Save whatever we can */
> -			wired =3D vcpu->arch.wired_tlb_limit;
> -		} else {
> -			vcpu->arch.wired_tlb =3D tlbs;
> -			vcpu->arch.wired_tlb_limit =3D wired;
> -		}
> -	}
> +	wired =3D min(wired, kvm_vz_guest_vtlb_size);

[Severity: Low]
Should kvm_vz_guest_vtlb_size be marked __read_mostly now that
kvm_vz_vcpu_save_wired() reads it on every vCPU exit?

It is currently placed in .bss immediately after last_vcpu[] and
last_exec_vcpu[], which are written on every vCPU load and run in
kvm_vz_vcpu_load() and kvm_vz_vcpu_load_tlb().  Sharing a cacheline with
those arrays can cause cross-CPU false sharing on SMP systems.

[ ... ]

> @@ -2926,20 +2914,20 @@ static int kvm_vz_enable_virtualization_cpu(void)
>  		guest_mmu_size =3D mmu_size - num_wired_entries() - 2;
>  		guest_mmu_size =3D kvm_vz_resize_guest_vtlb(guest_mmu_size);
>  		current_cpu_data.guest.tlbsize =3D guest_mmu_size + ftlb_size;
> -
> -		/*
> -		 * Write the VTLB size, but if another CPU has already written,
> -		 * check it matches or we won't provide a consistent view to the
> -		 * guest. If this ever happens it suggests an asymmetric number
> -		 * of wired entries.
> -		 */
> -		if (cmpxchg(&kvm_vz_guest_vtlb_size, 0, guest_mmu_size) &&
> -		    WARN(guest_mmu_size !=3D kvm_vz_guest_vtlb_size,
> -			 "Available guest VTLB size mismatch"))
> -			return -EINVAL;
>  		break;
>  	}
> =20
> +	/*
> +	 * Write the VTLB size, but if another CPU has already written,
> +	 * check it matches or we won't provide a consistent view to the
> +	 * guest. If this ever happens it suggests an asymmetric number
> +	 * of wired entries.
> +	 */
> +	if (cmpxchg(&kvm_vz_guest_vtlb_size, 0, guest_mmu_size) &&
> +	    WARN(guest_mmu_size !=3D kvm_vz_guest_vtlb_size,
> +		 "Available guest VTLB size mismatch"))
> +		return -EINVAL;

[Severity: Low]
If this check fails on CPU_CAVIUM_OCTEON3, does returning -EINVAL here
leave that CPU's root TLB halved?

The CPU_CAVIUM_OCTEON3 branch above already writes c0_cvmvmconfig and
updates current_cpu_data TLB sizes.  Because kvm_enable_virtualization_cpu()
leaves virtualization_enabled false on error,
kvm_vz_disable_virtualization_cpu() never runs to restore them.

Checking kvm_vz_guest_vtlb_size before mutating c0_cvmvmconfig, or calling
kvm_vz_disable_virtualization_cpu() before returning, would avoid leaving
the host CPU with a halved root TLB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D31
